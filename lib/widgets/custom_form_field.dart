import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField(
      {super.key,
      required this.controller,
      this.validator,
      required this.hintText,
      this.maxLines});
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? hintText;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xff282828),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xff6D6D6D),
          )),
    );
  }
}
