import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// AppTheme — Inter + Outfit premium font sistemi.
class AppTheme {
  AppTheme._();

  /// Heading text style — Inter, bold
  static TextStyle heading({double size = 24, FontWeight weight = FontWeight.w800, Color color = AppColors.textDark}) {
    return GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color);
  }

  /// Body text style — Outfit, regular
  static TextStyle body({double size = 14, FontWeight weight = FontWeight.w400, Color color = AppColors.textGrey}) {
    return GoogleFonts.outfit(fontSize: size, fontWeight: weight, color: color);
  }

  /// Label text style — Inter, semi-bold
  static TextStyle label({double size = 12, FontWeight weight = FontWeight.w600, Color color = AppColors.textGrey}) {
    return GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color);
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        surface: AppColors.surface,
        error: AppColors.error,
        onPrimary: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hintStyle: GoogleFonts.outfit(color: AppColors.textSecondary.withValues(alpha: 0.5)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
}
