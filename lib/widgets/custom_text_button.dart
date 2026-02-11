import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  CustomTextButton({
    super.key,required this.text,required this.onPressed
  });
  final String text;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed:onPressed,
        child:  Text(
          text,
          style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w400,
              color: Color(0xff5E63DB)),
        ));
  }
}
