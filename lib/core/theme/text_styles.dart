import 'package:flutter/material.dart';
import 'colors.dart';

class PipTextStyles {
  // Friendly, rounded, bold headers for children
  static const TextStyle buddyWelcome = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: PipColors.textDark,
    letterSpacing: 0.5,
    height: 1.2,
  );

  static const TextStyle storyTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w900,
    color: PipColors.purple,
    letterSpacing: 0.5,
  );

  static const TextStyle storyContent = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: PipColors.textDark,
    height: 1.6, // Generous line spacing for readability
    letterSpacing: 0.2,
  );

  static const TextStyle ctaButton = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: PipColors.textLight,
    letterSpacing: 0.8,
  );

  static const TextStyle questionText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: PipColors.textDark,
    height: 1.4,
  );

  static const TextStyle optionText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: PipColors.textDark,
  );

  static const TextStyle feedbackTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w900,
    color: PipColors.textLight,
    letterSpacing: 0.5,
  );

  static const TextStyle feedbackSubtitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: PipColors.textLight,
  );

  static const TextStyle errorText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: PipColors.error,
  );
}
