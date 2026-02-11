import 'package:docuflex/widgets/custom_elevetad_button.dart';
import 'package:docuflex/widgets/custom_text_filed.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/custom_rich_txet.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Custom_RichText(),
            const SizedBox(height: 40),
            const CustomTextField(
              labelTex: 'Email',
              hintText: 'Enter your email',
            ),
            const SizedBox(height: 40),
            Custom_ElevatedButton(
              width: double.infinity,
              backgroundColor: const Color(0xff5E63DB),
              text: "Send result email",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Result email has been sent!",
                      style: TextStyle(fontSize: 20),
                    ),
                    duration: Duration(seconds: 2),
                    backgroundColor: Color(0xff5E63DB),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
