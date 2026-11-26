import 'package:flutter/material.dart';

/// App Color Palette
/// Designed for a premium, clean aesthetic with purple & soft blue accents.
class AppColors {
  AppColors._();

  // Primary Palette (Deep Purple to Vibrant Violet)
  static const Color primary = Color(0xFF6750A4);
  static const Color primaryDark = Color(0xFF4F378B);
  static const Color primaryLight = Color(0xFFEADDFF);
  static const Color primaryContainer = Color(0xFFEADDFF);
  static const Color onPrimaryContainer = Color(0xFF21005D);

  // Secondary Palette (Soft Modern Blue / Cyan-Teal)
  static const Color secondary = Color(0xFF006C7A);
  static const Color secondaryLight = Color(0xFFB5EDF6);
  static const Color secondaryDark = Color(0xFF004F5A);
  static const Color secondaryContainer = Color(0xFFB5EDF6);
  static const Color onSecondaryContainer = Color(0xFF001F24);

  // Tertiary (Electric Violet / AI Accent)
  static const Color tertiary = Color(0xFF7D5260);
  static const Color aiAccent = Color(0xFF8B5CF6);
  static const Color aiGradientStart = Color(0xFF6366F1);
  static const Color aiGradientEnd = Color(0xFFA855F7);

  // Neutral Light
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceVariantLight = Color(0xFFF1F4F8);
  static const Color textPrimaryLight = Color(0xFF1E293B);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Neutral Dark
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color surfaceVariantDark = Color(0xFF334155);
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color borderDark = Color(0xFF334155);

  // Feedback Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Note Card Preset Colors
  static const List<Color> noteColors = [
    Color(0xFFFFFFFF), // Default White
    Color(0xFFFEF3C7), // Light Amber
    Color(0xFFDCFCE7), // Light Emerald
    Color(0xFFE0E7FF), // Light Indigo
    Color(0xFFFCE7F3), // Light Pink
    Color(0xFFCFFAFE), // Light Cyan
    Color(0xFFF3E8FF), // Light Purple
  ];
}
