

import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF5478FF);
  static const Color green = Color(0xFF37D6A0);
  static const Color orange = Color(0xFFFFA34D);
  static const Color purple = Color(0xFFAD7AFF);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF10131D),
    primaryColor: primary,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: green,
      surface: Color(0xFF1B2030),
    ),
    cardColor: const Color(0xFF1B2030),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF10131D),
      elevation: 0,
    ),
    useMaterial3: true,
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF5F6FA),
    primaryColor: primary,
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: green,
      surface: Colors.white,
    ),
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF5F6FA),
      elevation: 0,
    ),
    useMaterial3: true,
  );
}

// --------------------------------------------------
// MAIN NAVIGATION
