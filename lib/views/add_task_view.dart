import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky_app/models/task_model.dart';
import 'package:tasky_app/widgets/custom_form_field.dart';
import 'package:tasky_app/widgets/custom_text.dart';

// ignore: must_be_immutable
class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  bool isSwitche = true;

  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff181818),

      ///app bar
      appBar: AppBar(
        backgroundColor: const Color(0xff181818),
        title: const Text(
          'New Task',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: false,
        foregroundColor: const Color(0xffFFFCFC),
      ),

      /// body
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Task Name
              const CustomText(
                  text: 'Task Name',
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.white),
              const Gap(8),

              /// text field for Task Name
              CustomFormField(
                controller: taskNameController,
                hintText: 'Finish UI design for login screen',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your Task Name.';
                  }
                  return null;
                },
              ),

              const Gap(25),

              /// Task Description
              const CustomText(
                  text: 'Task Description',
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.white),

              const Gap(8),

              /// text field for Task description
              CustomFormField(
                controller: taskDescriptionController,
                hintText:
                    'Finish onboarding UI and hand off to devs by Thursday.',
                maxLines: 5,
              ),

              const Gap(25),

              /// High Priority Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                      text: 'High Priority',
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white),
                  Switch(
                      value: isSwitche,
                      activeTrackColor: const Color(0xff15B86C),
                      onChanged: (bool value) {
                        setState(() => isSwitche = value);
                      }),
                ],
              ),
              const Spacer(),

              /// Add Task Button
              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState?.validate() ?? false) {
                    TaskModel model = TaskModel(
                      taskName: taskNameController.text,
                      taskDescription: taskDescriptionController.text,
                      isHighPriority: isSwitche,
                    );

                    final pref = await SharedPreferences.getInstance();
                    final taskJson = pref.getString('tasks');
                    List<dynamic> taskList = [];
                    if (taskJson != null) {
                      taskList = jsonDecode(taskJson) as List<dynamic>;
                    }
                    taskList.add(model.toMap());
                    final taskEncode = jsonEncode(taskList);
                    await pref.setString('tasks', taskEncode);

                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff15B86C),
                  fixedSize: Size(MediaQuery.of(context).size.width, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: const Text(
                  'Add Task',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
              const Gap(15),
            ],
          ),
        ),
      ),
    );
  }
}
