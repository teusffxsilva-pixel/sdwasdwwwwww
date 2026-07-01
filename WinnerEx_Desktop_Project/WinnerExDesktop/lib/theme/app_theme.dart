import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF0052D4);
  static const Color secondary = Color(0xFF00C6FF);
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF0A0A0E);
  static const Color accent = Color(0xFF00FFD1);
  static const Color error = Color(0xFFFF2D55);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primary,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surface,
      error: error,
    ),
    textTheme: GoogleFonts.rajdhaniTextTheme(
      ThemeData.dark().textTheme,
    ),
  );

  static BoxDecoration glassDecoration = BoxDecoration(
    color: Colors.white.withOpacity(0.05),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: Colors.white.withOpacity(0.1),
      width: 1,
    ),
  );
}
