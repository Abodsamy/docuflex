import 'package:flutter/material.dart';

class Custom_Text extends StatelessWidget {
  const Custom_Text({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Sign In",
      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
    );
  }
}
