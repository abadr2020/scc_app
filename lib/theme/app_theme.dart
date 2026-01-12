import 'package:flutter/material.dart';

class AppTheme {
  // Baby Blue Palette
  static const Color primaryBlue = Color(0xFF89CFF0); // Baby Blue
  static const Color deepBlue = Color(0xFF0077BE);
  static const Color lightBlueBg = Color(0xFFF0F8FF); // Alice Blue
  static const Color darkText = Color(0xFF2C3E50);
  static const Color cardBg = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: lightBlueBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: deepBlue,
        primary: deepBlue,
        secondary: primaryBlue,
        background: lightBlueBg,
      ),
      useMaterial3: true,
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadowColor: Colors.blue.withOpacity(0.2),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: deepBlue),
        titleTextStyle: TextStyle(
          color: deepBlue,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: darkText, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: darkText, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: darkText),
        bodyMedium: TextStyle(color: darkText),
      ),
    );
  }
}
