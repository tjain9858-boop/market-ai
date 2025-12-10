
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // --- "Midnight Slate" Color Palette ---
  static const Color background = Color(0xFF020617);
  static const Color surface = Color(0xFF0f172a);
  static const Color primaryAccent = Color(0xFF6366f1);
  static const Color tradeGreen = Color(0xFF34d399);
  static const Color tradeRed = Color(0xFFf87171);
  static const Color textPrimary = Color(0xFFe2e8f0);
  static const Color textSecondary = Color(0xFF94a3b8);

  // --- Glow Effect for Buttons (as a box shadow) ---
  static final BoxShadow glowGreen = BoxShadow(
    color: tradeGreen.withOpacity(0.5),
    blurRadius: 16,
    spreadRadius: 2,
    offset: const Offset(0, 0),
  );

  static final BoxShadow glowRed = BoxShadow(
    color: tradeRed.withOpacity(0.5),
    blurRadius: 16,
    spreadRadius: 2,
    offset: const Offset(0, 0),
  );

  // --- Main Application Theme ---
  static ThemeData get darkTheme {
    final textTheme = GoogleFonts.manropeTextTheme().apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: primaryAccent,
      colorScheme: const ColorScheme.dark(
        primary: primaryAccent,
        secondary: primaryAccent,
        surface: surface,
        onSurface: textPrimary,
        error: tradeRed,
        onError: Colors.white,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent, // For glassmorphism
        elevation: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: textPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface.withOpacity(0.8),
        selectedItemColor: primaryAccent,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
