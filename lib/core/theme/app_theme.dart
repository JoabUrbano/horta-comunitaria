import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.accentForeground,
    required this.success,
    required this.warning,
    required this.info,
    required this.chart1,
    required this.chart2,
    required this.chart3,
    required this.chart4,
    required this.chart5,
  });

  final Color? muted;
  final Color? mutedForeground;
  final Color? accent;
  final Color? accentForeground;
  final Color? success;
  final Color? warning;
  final Color? info;
  final Color? chart1;
  final Color? chart2;
  final Color? chart3;
  final Color? chart4;
  final Color? chart5;

  @override
  AppColorsExtension copyWith({
    Color? muted,
    Color? mutedForeground,
    Color? accent,
    Color? accentForeground,
    Color? success,
    Color? warning,
    Color? info,
    Color? chart1,
    Color? chart2,
    Color? chart3,
    Color? chart4,
    Color? chart5,
  }) {
    return AppColorsExtension(
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      accent: accent ?? this.accent,
      accentForeground: accentForeground ?? this.accentForeground,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      chart1: chart1 ?? this.chart1,
      chart2: chart2 ?? this.chart2,
      chart3: chart3 ?? this.chart3,
      chart4: chart4 ?? this.chart4,
      chart5: chart5 ?? this.chart5,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) {
      return this;
    }
    return AppColorsExtension(
      muted: Color.lerp(muted, other.muted, t),
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t),
      accent: Color.lerp(accent, other.accent, t),
      accentForeground: Color.lerp(accentForeground, other.accentForeground, t),
      success: Color.lerp(success, other.success, t),
      warning: Color.lerp(warning, other.warning, t),
      info: Color.lerp(info, other.info, t),
      chart1: Color.lerp(chart1, other.chart1, t),
      chart2: Color.lerp(chart2, other.chart2, t),
      chart3: Color.lerp(chart3, other.chart3, t),
      chart4: Color.lerp(chart4, other.chart4, t),
      chart5: Color.lerp(chart5, other.chart5, t),
    );
  }
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        onPrimary: AppColors.lightPrimaryForeground,
        secondary: AppColors.lightSecondary,
        onSecondary: AppColors.lightSecondaryForeground,
        surface: AppColors.lightBackground,
        onSurface: AppColors.lightForeground,
        surfaceContainerLowest: AppColors.lightCard,
        error: AppColors.lightDestructive,
        onError: AppColors.lightDestructiveForeground,
        outlineVariant: AppColors.lightBorder,
      ),
      scaffoldBackgroundColor: AppColors.lightBackground,
      textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
      extensions: const [
        AppColorsExtension(
          muted: AppColors.lightMuted,
          mutedForeground: AppColors.lightMutedForeground,
          accent: AppColors.lightAccent,
          accentForeground: AppColors.lightAccentForeground,
          success: AppColors.lightSuccess,
          warning: AppColors.lightWarning,
          info: AppColors.lightInfo,
          chart1: AppColors.chart1,
          chart2: AppColors.chart2,
          chart3: AppColors.chart3,
          chart4: AppColors.chart4,
          chart5: AppColors.chart5,
        ),
      ],
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        onPrimary: AppColors.darkPrimaryForeground,
        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkSecondaryForeground,
        surface: AppColors.darkBackground,
        onSurface: AppColors.darkForeground,
        surfaceContainerLowest: AppColors.darkCard,
        error: AppColors.darkDestructive,
        onError: AppColors.darkDestructiveForeground,
        outlineVariant: AppColors.darkBorder,
      ),
      scaffoldBackgroundColor: AppColors.darkBackground,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      extensions: const [
        AppColorsExtension(
          muted: AppColors.darkMuted,
          mutedForeground: AppColors.darkMutedForeground,
          accent: AppColors.darkAccent,
          accentForeground: AppColors.darkAccentForeground,
          success: AppColors.darkSuccess,
          warning: AppColors.darkWarning,
          info: AppColors.darkInfo,
          chart1: AppColors.chart1,
          chart2: AppColors.chart2,
          chart3: AppColors.chart3,
          chart4: AppColors.chart4,
          chart5: AppColors.chart5,
        ),
      ],
    );
  }
}
