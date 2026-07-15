import 'package:flutter/material.dart';

abstract final class AppTheme {
  
  static ThemeData get dark {
    final base = ThemeData.dark();

    return base.copyWith(
      scaffoldBackgroundColor: Colors.black,
      colorScheme: base.colorScheme.copyWith(
        surface: Color(0xFF141416),
        primary: Color(0xFF6FA89F),
        secondary: Color(0xFF8C8C90),
        error: Color(0xFFB9666D),
      )
    );
  }
}