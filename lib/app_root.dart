import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
class DocuFlex extends StatelessWidget {
  const DocuFlex({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
