import 'package:flutter/material.dart';

/// AppColors — Premium rəng sistemi.
class AppColors {
  AppColors._();

  // Base
  static const Color background = Color(0xFF0F0F23);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color scaffoldLight = Color(0xFFF8F9FB);

  // Brand
  static const Color primary = Color(0xFF4DA3FF);
  static const Color primaryDark = Color(0xFF265280);
  static const Color primaryLight = Color(0xFFE8F2FF);

  // States
  static const Color success = Color(0xFF00D68F);
  static const Color error = Color(0xFFFF4D4F);
  static const Color warning = Color(0xFFFF9F43);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0AB);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textGrey = Color(0xFF6B7280);

  // UI extras
  static const Color divider = Color(0xFFE5E7EB);
  static const Color shimmer = Color(0xFFF3F4F6);
  static const Color searchBg = Color(0xFFF3F4F6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF4DA3FF), Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Banner gradients
  static const LinearGradient bannerStrength = LinearGradient(
    colors: [Color(0xFF1A1A2E), Color(0xFF2D2D44), Color(0xFF4DA3FF)],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  static const LinearGradient bannerCardio = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFF9F43), Color(0xFFFFD93D)],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  static const LinearGradient bannerYoga = LinearGradient(
    colors: [Color(0xFF764BA2), Color(0xFF9B59B6), Color(0xFFE040FB)],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  // Guest overlay
  static const Color guestOverlayBg = Color(0xCC1A1A2E);
}
