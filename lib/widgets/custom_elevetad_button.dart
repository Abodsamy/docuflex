import 'package:flutter/material.dart';

class Custom_ElevatedButton extends StatelessWidget {
  Custom_ElevatedButton(
      {super.key,
        required this.backgroundColor,
        required this.text,
        required this.width,
        required this.onPressed,

      });

  final Color backgroundColor;
  final String text;
  final double width;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed:onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}