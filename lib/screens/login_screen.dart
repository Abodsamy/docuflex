import 'package:docuflex/screens/forgot_password_screen.dart';
import 'package:docuflex/screens/register_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:docuflex/widgets/custom_rich_txet.dart';
import 'package:docuflex/widgets/custom_text.dart';
import '../widgets/custom_divider.dart';
import '../widgets/custom_elevetad_button.dart';
import '../widgets/custom_social_login_button.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_text_filed.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 60,
                ),
                const Custom_RichText(),
                const SizedBox(height: 20),
                const Custom_Text(),
                const SizedBox(height: 30),
                const CustomTextField(
                  labelTex: 'Email',
                  hintText: 'Enter your email',
                ),
                const SizedBox(height: 20),
                const CustomTextField(
                  labelTex: 'Password',
                  hintText: 'Enter your password',
                  obscureText: true,
                  suffixIcon: Icon(Icons.visibility),

                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomTextButton(
                      text: "forgot password ?",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ForgotPassword()),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Custom_ElevatedButton(
                  backgroundColor: const Color(0xff5E63DB),
                  text: 'NEXT',
                  width: double.infinity, onPressed: () {  },
                ),
                const SizedBox(height: 30),
                const CustomDivider(),
                const SizedBox(height: 10),
                const SocialLoginButton(
                  icon: Icon(
                    Icons.apple,
                    size: 35,
                    color: Colors.black,
                  ),
                  text: "Continue with Apple",
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  icon: Image.asset(
                    "assets/images/google-logo.png",
                    width: 30,
                    height: 30,
                  ),
                  text: "Continue with Google",
                ),
                const SizedBox(height: 10),
                const SocialLoginButton(
                  icon: Icon(
                    Icons.facebook,
                    size: 30,
                    color: Colors.blue,
                  ),
                  text: "Continue with Facebook",
                ),
                const SizedBox(height: 20),
                CustomTextButton(
                  text: "create a Account",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegisterScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
