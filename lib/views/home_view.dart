import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky_app/models/task_model.dart';
import 'package:tasky_app/views/add_task_view.dart';
import 'package:tasky_app/widgets/custom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String? username;
  List<TaskModel> task = [];
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _loadUsername();
    _loadTask();
  }

  void _loadUsername() async {
    final pref = await SharedPreferences.getInstance();
    username = pref.getString('username');
    setState(() {});
  }

  void _loadTask() async {
    setState(() {
      isLoading = true;
    });
    await Future.delayed(const Duration(seconds: 2));
    final pref = await SharedPreferences.getInstance();
    final finalTask = pref.getString('tasks');
    if (finalTask != null) {
      final taskDecode = jsonDecode(finalTask) as List<dynamic>;

      setState(() {
        task = taskDecode.map((element) {
          return TaskModel.fromJson(element);
        }).toList();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff181818),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(15),

              /// app bar
              Row(
                children: [
                  // person
                  const CircleAvatar(
                    maxRadius: 28,
                    backgroundColor: Colors.black,
                    backgroundImage:
                        AssetImage('assist/image/Leading element.png'),
                  ),
                  const Gap(10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'Good Evening, $username',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                      const CustomText(
                        text: 'One task at a time.One step closer.',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const Gap(15),
                  const CircleAvatar(
                    minRadius: 18,
                    backgroundColor: Color(0xff282828),
                    child: Icon(
                      Icons.wb_sunny_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const Gap(30),

              /// text
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                      text: 'Yuhuu ,Your work Is ',
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                      color: Colors.white),
                  Row(
                    children: [
                      const CustomText(
                        text: 'almost done !',
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                      const Gap(10),
                      SvgPicture.asset(
                        'assist/image/waving_hand.svg.svg',
                        width: 36,
                      ),
                    ],
                  ),
                ],
              ),
              const Gap(15),

              /// header of task list
              const CustomText(
                  text: 'My Tasks',
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Color(0xffFFFCFC)),
              const Gap(5),

              /// task list
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 60),
                        itemCount: task.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Container(
                              height: 56,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xff282828),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  children: [
                                    /// checkbox
                                    Checkbox(
                                      activeColor: const Color(0xff15B86C),
                                      value: task[index].isDone,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      onChanged: (bool? value) async {
                                        setState(() {
                                          task[index].isDone = value ?? false;
                                        });
                                        final pref = await SharedPreferences
                                            .getInstance();
                                        final updatedTask = task
                                            .map((element) => element.toMap())
                                            .toList();
                                        pref.setString(
                                            'tasks', jsonEncode(updatedTask));
                                      },
                                    ),
                                    const Gap(5),

                                    /// task name and description
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task[index].taskName,
                                            maxLines: 1,
                                            style: TextStyle(
                                              decoration: task[index].isDone
                                                  ? TextDecoration.lineThrough
                                                  : TextDecoration.none,
                                              color: task[index].isDone
                                                  ? const Color(0xffA0A0A0)
                                                  : const Color(0xffFFFCFC),
                                              overflow: TextOverflow.ellipsis,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Text(
                                            task[index].taskDescription,
                                            maxLines: 1,
                                            style: TextStyle(
                                              decoration: task[index].isDone
                                                  ? TextDecoration.lineThrough
                                                  : TextDecoration.none,
                                              color: const Color(0xffC6C6C6),
                                              overflow: TextOverflow.ellipsis,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    /// more icon
                                    IconButton(
                                      icon: Icon(
                                        Icons.more_vert,
                                        color: task[index].isDone
                                            ? const Color(0xffA0A0A0)
                                            : const Color(0xffFFFCFC),
                                      ),
                                      onPressed: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: SizedBox(
        height: 44,
        child: FloatingActionButton.extended(
          backgroundColor: const Color(0xff15B86C),
          foregroundColor: const Color(0xffFFFCFC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          onPressed: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (context) {
              return const AddTaskView();
            }));
            _loadTask();
          },
          icon: const Icon(Icons.add),
          label: const Text(
            'Add New Task',
          ),
        ),
      ),
    );
  }
}
