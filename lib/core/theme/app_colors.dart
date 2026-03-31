import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors - High-End Auction Editorial
  static const Color primary = Color(0xFF005DAC);
  static const Color onPrimary = Colors.white;
  static const Color primaryContainer = Color(0xFF1976D2);
  static const Color onPrimaryContainer = Color(0xFFFFFFFF);

  // Status Colors (Accents of Urgency)
  static const Color secondary = Color(0xFF8F4E00); // Ending Soon
  static const Color onSecondary = Colors.white;
  static const Color secondaryContainer = Color(0xFFFF8F06);
  
  static const Color tertiary = Color(0xFF006C1B); // Live / Success
  static const Color onTertiary = Colors.white;
  static const Color tertiaryContainer = Color(0xFF278631);

  // Legacy aliases for existing code
  static const Color success = tertiary;
  static const Color onSuccess = onTertiary;

  // Background and Surface
  static const Color background = Color(0xFFF9F9FF);
  static const Color onBackground = Color(0xFF181C21);
  
  static const Color surface = Color(0xFFF9F9FF);
  static const Color onSurface = Color(0xFF181C21);
  static const Color onSurfaceVariant = Color(0xFF414752);

  // Tonal Surfaces (The 'No-Line' Rule)
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F3FC); 
  static const Color surfaceContainer = Color(0xFFECEDF6);
  static const Color surfaceContainerHigh = Color(0xFFE6E8F0);
  static const Color surfaceContainerHighest = Color(0xFFE0E2EA);

  // Support Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Colors.white;

  // Outlines (Ghost Borders - use with 20% opacity)
  static const Color outline = Color(0xFF717783);
  static const Color outlineVariant = Color(0xFFC1C6D4);
  
  // Text
  static const Color textPrimary = Color(0xFF181C21);
  static const Color textSecondary = Color(0xFF414752);
  
  // Legacy aliases
  static const Color surfaceVariant = Color(0xFFF2F3FC);
}
