import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xff013f81);
  static const Color secondary = Color(0xff032652);

  // Splash gradient (placeholder — bata do to final karunga)
  static const Color splashTop = Color(0xff032652);
  static const Color splashBottom = Color(0xff013f81);
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      splashTop,
      splashBottom,
    ],
  );


  static const Color background = Color(0xFFF5F6FA);
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Color(0xFF757575);
  static const Color success = Color(0xFF2E7D32);
  static const Color error = Color(0xffec1c24);
}