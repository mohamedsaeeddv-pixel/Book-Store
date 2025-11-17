import 'package:book_store/core/utils/styles.dart';
import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  const Custombutton(
      {super.key,
      required this.backgroundColor,
      this.borderRadius,
      required this.textColor,
      required this.title, required this.onPressed,});
  final Color backgroundColor;
  final String title;
  final BorderRadius? borderRadius;
  final Color textColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(backgroundColor),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(12))),
      ),
      onPressed:onPressed ,
      child: Text(
        title,
        style: Styles.textstyle18.copyWith(color: textColor),
      ),
    );
  }
}
