import 'package:flutter/material.dart';
import 'package:sign_up_screen/core/resources/app_colors.dart';
import 'package:sign_up_screen/presentation/auth/sign_up_screen.dart';

class SignUpScreenApp extends StatefulWidget {
  const SignUpScreenApp({super.key});

  @override
  State<SignUpScreenApp> createState() => _SignUpScreenAppState();
}

class _SignUpScreenAppState extends State<SignUpScreenApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColors.primaryColor),
      home: SignUpScreen(),
    );
  }
}
