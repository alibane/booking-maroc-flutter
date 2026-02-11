import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color beige = Color(0xFFD8C3A5);
  static const Color beigeClair = Color(0xFFF4EDE0);
  static const Color ocre = Color(0xFFE07A5F);
  static const Color marron = Color(0xFF3D2C2E);

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: beige,
        secondary: ocre,
        surface: beigeClair,
        onSurface: marron,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(),
      scaffoldBackgroundColor: beigeClair,
    );
  }
}
