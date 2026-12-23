import 'package:flutter/material.dart';

/// Core color tokens for BREEZY WORLD.
/// Deep charcoal-violet surfaces paired with illuminated neon accents
/// (purple, violet, magenta, cyan, electric blue, and orange).
class BreezyColors {
  BreezyColors._();

  // Base surfaces (avoid pure flat black)
  static const Color background = Color(0xFF161224);
  static const Color surface = Color(0xFF211A38);
  static const Color surfaceElevated = Color(0xFF2A2147);

  // Illuminated brand accents
  static const Color violet = Color(0xFF8B5CF6);
  static const Color magenta = Color(0xFFE83E9E);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color electricBlue = Color(0xFF3B82F6);
  static const Color orange = Color(0xFFFB923C);

  // Text colors (WCAG AA+ contrast on dark plum surfaces)
  static const Color ink = Color(0xFFF7F5FF);
  static const Color muted = Color(0xFFB8B0D4);
  static const Color hairline = Color(0x1CFFFFFF);
}
