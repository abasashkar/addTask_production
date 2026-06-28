import 'package:flutter/material.dart';

/// Centralized color palette for the dashboard, derived from the design.
class AppColors {
  AppColors._();

  // Surfaces
  static const Color scaffold = Color(0xFFF5F6FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color sidebar = Color(0xFFFFFFFF);

  // Brand
  static const Color primary = Color(0xFF6C5DD3);
  static const Color primarySoft = Color(0xFFEDEBFB);
  static const Color accentPink = Color(0xFFFF6B81);
  static const Color accentBlue = Color(0xFF4C9AFF);

  // Dark cards (calendar / birthday / anniversary panel)
  static const Color darkPanel = Color(0xFF1F1D2B);
  static const Color darkPanelSoft = Color(0xFF2A2840);
  static const Color darkPanelBorder = Color(0xFF353347);

  // Text
  static const Color textPrimary = Color(0xFF1B1B2F);
  static const Color textSecondary = Color(0xFF8E8EA9);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnDarkMuted = Color(0xFF9D9BB5);

  // Misc
  static const Color divider = Color(0xFFEDEEF3);
  static const Color chartUp = Color(0xFF6C5DD3);
  static const Color chartDown = Color(0xFFFF6B81);

  // Hero gradient
  static const List<Color> heroGradient = [
    Color(0xFF7B61FF),
    Color(0xFF6C5DD3),
    Color(0xFF8E4DFF),
  ];
}
