import 'package:docuflex/screens/login_screen.dart';
import 'package:docuflex/widgets/custom_text_filed.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_divider.dart';
import '../widgets/custom_elevetad_button.dart';
import '../widgets/custom_rich_txet.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CustomRichText(),
              const SizedBox(
                height: 50,
              ),
              const CustomTextField(
                hintText: 'Enter your email',
                labelTex: 'Email',
              ),
              const SizedBox(height: 20),
              const CustomTextField(
                hintText: 'Enter your phone',
                labelTex: 'phone',
                obscureText: true,
                suffixIcon: Icon(Icons.phone),
              ),
              const SizedBox(
                height: 20,
              ),
              const CustomTextField(
                hintText: 'Enter your name',
                labelTex: "name",
                obscureText: true,
              ),
              const SizedBox(height: 20),

              const CustomTextField(
                hintText: 'Enter your password',
                labelTex: 'Password',
                obscureText: true,
                suffixIcon: Icon(Icons.visibility),
              ),
              const SizedBox(height: 20),
              const CustomTextField(
                hintText: 'Confirm your password',
                labelTex: 'Confirm Password',
                obscureText: true,
                suffixIcon: Icon(Icons.visibility),
              ),
              const SizedBox(height: 20),
              CustomElevatedButton(
                width: double.infinity,
                backgroundColor: const Color(0xff5E63DB),
                text: "Register",
                onPressed: () {},
              ),
              const CustomDivider(),
              const SizedBox(
                height: 10,
              ),
              CustomElevatedButton(
                width: double.infinity,
                backgroundColor: const Color(0xff5E63DB),
                text: "Already has an account",
                onPressed: () {
                  Navigator.pop(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
