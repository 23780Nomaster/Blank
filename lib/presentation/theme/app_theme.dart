import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData darkMedievalTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFD4AF37), // Metallic Gold
      secondary: Color(0xFF8B0000), // Dark Red (Blood/Health)
      tertiary: Color(0xFF00008B), // Dark Blue (Mana)
      surface: Color(0xFF2C2C2C), // Dark Stone Grey
      background: Color(0xFF1E1E1E), // Very Dark Grey
      onPrimary: Colors.black,
      onSecondary: Colors.white,
      onSurface: Color(0xFFE0E0E0),
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.medievalSharp(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: const Color(0xFFD4AF37),
      ),
      displayMedium: GoogleFonts.medievalSharp(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFFD4AF37),
      ),
      bodyLarge: GoogleFonts.medievalSharp(
        fontSize: 16,
        color: const Color(0xFFE0E0E0),
      ),
      bodyMedium: GoogleFonts.medievalSharp(
        fontSize: 14,
        color: const Color(0xFFB0B0B0),
      ),
    ),
    cardTheme: CardTheme(
      color: const Color(0xFF2C2C2C),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFF444444), width: 1),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4A4A4A),
        foregroundColor: const Color(0xFFD4AF37),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFFD4AF37)),
        ),
        textStyle: GoogleFonts.medievalSharp(fontSize: 16),
      ),
    ),
  );
}
