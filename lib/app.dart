import 'package:flutter/material.dart';
import 'package:meditationapp_ui/screen/signup_signin_screen.dart';
class MeditationUiApp extends StatelessWidget {
  const MeditationUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupSigninScreen(),
    );
  }
}
