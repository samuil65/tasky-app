import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky_app/views/home_view.dart';
import 'package:tasky_app/widgets/custom_form_field.dart';
import 'package:tasky_app/widgets/custom_text.dart';

class WelcomeView extends StatelessWidget {
  WelcomeView({super.key});

  final TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff181818),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Logo and Title

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assist/image/logo.svg.svg'),
                        const Gap(10),
                        const CustomText(
                          text: 'Tasky',
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ],
                    ),

                    // Welcome Message
                    const Gap(120),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: 'Welcome To Tasky ',
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                        SvgPicture.asset('assist/image/waving_hand.svg.svg'),
                      ],
                    ),

                    // Subtitle
                    const Gap(5),
                    const CustomText(
                        text: 'Your productivity journey starts here.',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.white),

                    // image
                    const Gap(20),
                    SvgPicture.asset('assist/image/table.svg.svg'),

                    // Full Name Label
                    const Gap(30),
                    const Padding(
                      padding: EdgeInsets.only(right: 290),
                      child: CustomText(
                        text: 'Full Name',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),

                    // Full Name TextField
                    const Gap(8),
                    CustomFormField(
                        controller: controller,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your full name.';
                          }
                          return null;
                        },
                        hintText: 'e.g. Samuil Hosny'),

                    // Get Started Button
                    const Gap(20),

                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          final pref = await SharedPreferences.getInstance();
                          await pref.setString(
                              'username', controller.value.text);
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const HomeView()));
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff15B86C),
                        fixedSize: const Size(double.infinity, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Text('Let’s Get Started',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white)),
                    ),
                    const Gap(100),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
