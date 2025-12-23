import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette
  static const Color primary = Color(0xFF2BCDEE); // Cyan from React
  static const Color primaryDark = Color(0xFF0097B2); // Darker shade for contrast if needed

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color backgroundDark = Color(0xFF111718);

  // Surfaces
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1C2527);

  // Text
  static const Color textLightPrimary = Color(0xFF111718);
  static const Color textLightSecondary = Color(0xFF64748B); // Slate 500
  static const Color textDarkPrimary = Color(0xFFFFFFFF);
  static const Color textDarkSecondary = Color(0xFF9DB4B9);

  // Status
  static const Color success = Color(0xFF2BCDEE); // Using primary for success checkmark as per React
  static const Color error = Color(0xFFEF4444); // Red 500
}
