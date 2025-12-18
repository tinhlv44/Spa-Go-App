import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: Color(0xFF4CAF50),
    //scaffoldBackgroundColor: Color(0xFFFAFAF5),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF4CAF50),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    textTheme: TextTheme(
      //bodyLarge: TextStyle(color: Color(0xFF333333)),
      bodyLarge: TextStyle(color: Colors.black),
      //bodyMedium: TextStyle(color: Color(0xFF757575)),
      bodyMedium: TextStyle(color: Colors.black),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: Color(0xFF4CAF50),
      secondary: Color(0xFF8BC34A),
      error: Color(0xFFF44336),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
    ),
  );
}
