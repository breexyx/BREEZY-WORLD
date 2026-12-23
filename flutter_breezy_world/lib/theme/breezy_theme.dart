import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'breezy_colors.dart';

class BreezyTheme {
  BreezyTheme._();

  static ThemeData build() {
    final baseText = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: BreezyColors.background,
      colorScheme: const ColorScheme.dark(
        primary: BreezyColors.magenta,
        secondary: BreezyColors.cyan,
        tertiary: BreezyColors.orange,
        surface: BreezyColors.surface,
        onSurface: BreezyColors.ink,
        onPrimary: BreezyColors.ink,
      ),
      textTheme: baseText.copyWith(
        displayLarge: GoogleFonts.unbounded(
          fontWeight: FontWeight.w800,
          color: BreezyColors.ink,
          letterSpacing: -0.8,
        ),
        headlineMedium: GoogleFonts.unbounded(
          fontWeight: FontWeight.w700,
          color: BreezyColors.ink,
          letterSpacing: -0.4,
        ),
        bodyLarge: baseText.bodyLarge?.copyWith(color: BreezyColors.ink),
        bodyMedium: baseText.bodyMedium?.copyWith(color: BreezyColors.muted),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BreezyColors.surface.withOpacity(0.92),
        indicatorColor: BreezyColors.violet.withOpacity(0.26),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? BreezyColors.ink : BreezyColors.muted,
          );
        }),
      ),
    );
  }
}
