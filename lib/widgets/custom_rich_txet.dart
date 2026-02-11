import 'package:flutter/material.dart';

class Custom_RichText extends StatelessWidget {
  const Custom_RichText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        text: 'Docu',
        style: TextStyle(
            color: Color(0xff1D253C),
            fontSize: 35,
            fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: 'Flex',
            style: TextStyle(
              color: Color(0xff5E63DB),
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
