import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Cosmic Palette
  static const Color darkBackground = Color(0xFF0B011D);
  static const Color violetDeep = Color(0xFF2E0259);
  static const Color mauveBright = Color(0xFFB388FF);
  static const Color purpleLight = Color(0xFF7C4DFF);
  static const Color accentCyan = Color(0xFF00E5FF);
  static const Color textMain = Colors.white;
  static const Color textSecondary = Color(0xFFB0BEC5);

  // Gradients
  static const LinearGradient cosmicGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      violetDeep,
      Color(0xFF4A148C),
      Color(0xFF1A237E),
    ],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF6200EA),
      Color(0xFFD500F9),
    ],
  );

  static ThemeData get lightTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBackground,
        primaryColor: purpleLight,
        colorScheme: const ColorScheme.dark(
          primary: purpleLight,
          secondary: accentCyan,
          surface: Color(0xFF1E1E2E),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          const TextTheme(
            displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textMain),
            titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: textMain),
            bodyLarge: TextStyle(fontSize: 16, color: textMain),
            bodyMedium: TextStyle(fontSize: 14, color: textSecondary),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: textMain,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
      );
}
