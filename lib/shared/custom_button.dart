import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.backgroundcolor,
    required this.textcolor,
    this.borderRadius,
    required this.text,
    this.onPressed,
    this.height,
  });
  final double? height;
  final Color backgroundcolor;
  final Color textcolor;
  final BorderRadius? borderRadius;
  final void Function()? onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: Size(double.infinity, height ?? 50),
        backgroundColor: backgroundcolor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(16),
        ),
      ),
      child: Text(
        text,
        style: Styles.textstyle16.copyWith(
          color: textcolor,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
