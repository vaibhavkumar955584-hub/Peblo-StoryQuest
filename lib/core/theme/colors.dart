import 'package:flutter/material.dart';

class PipColors {
  // Brand Colors - High Contrast for Kids & Accessibility
  static const Color yellow = Color(0xFFFFD000);   // Primary Action
  static const Color purple = Color(0xFF8A56EC);   // Magical/Primary Theme
  static const Color blue = Color(0xFF38B6FF);     // Friendly Accent
  static const Color orange = Color(0xFFFF7E40);   // Secondary CTA
  
  // Feedback Colors
  static const Color success = Color(0xFF2E7D32);  // AA Compliant Green
  static const Color error = Color(0xFFD32F2F);    // AA Compliant Red
  static const Color warning = Color(0xFFF57C00);

  // Text & Neutrals
  static const Color textDark = Color(0xFF1A1C1E); // Improved contrast
  static const Color textBody = Color(0xFF42474E);
  static const Color textLight = Colors.white;
  static const Color cardBg = Colors.white;
  
  // Soft Gradient background
  static const List<Color> backgroundGradient = [
    Color(0xFFFFFDF5),
    Color(0xFFFFF4D6),
  ];

  static const List<Color> storyCardGradient = [
    Color(0xFFFFFFFF),
    Color(0xFFF7F9FC),
  ];

  // Progress Bar
  static const Color progressBackground = Color(0xFFE1E2E4);
}
