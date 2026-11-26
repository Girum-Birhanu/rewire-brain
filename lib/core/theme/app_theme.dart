import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Strict 3-color vector palette + thermal heat-map spectrum for Brain Health & Risk visuals.
class AppColors {
  AppColors._();

  // Core 3-Color Vector Palette
  static const Color canvas = Color(0xFF121619); // Deep Slate Charcoal
  static const Color ink = Color(0xFFF4F6F8);    // Crisp Off-White
  static const Color accent = Color(0xFF2A9D8F); // Calm Sage Teal

  // Derived opacities strictly from the 3 core colors
  static Color ink70 = ink.withValues(alpha: 0.70);
  static Color ink45 = ink.withValues(alpha: 0.45);
  static Color ink14 = ink.withValues(alpha: 0.14);
  static Color ink06 = ink.withValues(alpha: 0.06);
  static Color ink03 = ink.withValues(alpha: 0.03);
  static Color accent20 = accent.withValues(alpha: 0.20);
  static Color accent12 = accent.withValues(alpha: 0.12);

  // Temperature Heat Map Spectrum (Cool/Rewired -> Hot/Triggered)
  static const Color thermalCool = Color(0xFF2B7FFF);
  static const Color thermalCalm = Color(0xFF2A9D8F);
  static const Color thermalWarm = Color(0xFFF4A261);
  static const Color thermalHot = Color(0xFFE63946);

  /// Maps a 0–100 heat score (0 = coolest/rewired, 100 = hottest/triggered) to a thermal color.
  static Color thermalColorForHeat(int heat) {
    if (heat <= 28) return thermalCool;
    if (heat <= 52) return thermalCalm;
    if (heat <= 74) return thermalWarm;
    return thermalHot;
  }

  static String thermalLabelForHeat(int heat) {
    if (heat <= 28) return 'Cool';
    if (heat <= 52) return 'Balanced';
    if (heat <= 74) return 'Warm';
    return 'High Heat';
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData build() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.canvas,
        primary: AppColors.accent,
        onPrimary: AppColors.canvas,
        secondary: AppColors.accent,
        onSecondary: AppColors.canvas,
        onSurface: AppColors.ink,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      dividerColor: AppColors.ink14,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.canvas,
        hintStyle: TextStyle(color: AppColors.ink45, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.ink14),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.accent,
        inactiveTrackColor: AppColors.ink14,
        thumbColor: AppColors.accent,
        overlayColor: AppColors.accent20,
      ),
    );
  }
}
