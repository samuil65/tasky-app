import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton(
      {super.key,
      required this.onPressed,
      this.backgroundColor,
      this.fixedSize,
      this.borderRadius,
      required this.textButton,
      this.fontSize,
      this.fontWeight,
      this.color});
  final String Function() onPressed;
  final Color? backgroundColor;
  final Size? fixedSize;
  final double? borderRadius;
  final String textButton;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        fixedSize: fixedSize,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 50),
        ),
      ),
      child: Text(textButton,
          style: TextStyle(
              fontSize: fontSize, fontWeight: fontWeight, color: color)),
    );
  }
}
