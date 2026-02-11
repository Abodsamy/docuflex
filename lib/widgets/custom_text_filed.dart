import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.labelTex,
    this.obscureText = false,
    this.controller,
    this.suffixIcon,
  });

  final String hintText;
  final String labelTex;
  final bool obscureText;
  final TextEditingController? controller;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            hintText: hintText,
            labelText: labelTex,
            suffixIcon: suffixIcon != null ? suffixIcon : null,
          ),
        ),
      ],
    );
  }
}
