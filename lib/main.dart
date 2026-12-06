import 'package:flutter/material.dart';
import 'package:bankapp/core/theme/app_theme.dart';
import 'package:bankapp/screens/splash/splash_screen.dart';

void main() {
  runApp(const MyBankApp());
}

class MyBankApp extends StatelessWidget {
  const MyBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}