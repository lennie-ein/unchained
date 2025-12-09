import 'package:flutter/material.dart';

class AppColors {
  static const Color unchainGreen = Color(0xFF58CC02);
  static const Color unchainYellow = Color(0xFFFFD93D);
  static const Color unchainBlue = Color(0xFF55C2FF);
  static const Color unchainCoral = Color(0xFFFF6F6F);
  static const Color unchainPurple = Color(0xFFCE82FF);
  static const Color unchainPink = Color(0xFFFF9ECD);

  static const Color backgroundLight = Color(0xFFF7F7F7);
  static const Color backgroundDark = Color(0xFF1F1F1F);
  static const Color cardBackground = Colors.white;
  static const Color cardBackgroundDark = Color(0xFF2A2A2A);

  static const Color textPrimary = Color(0xFF3C3C3C);
  static const Color textSecondary = Color(0xFF777777);
  static const Color textLight = Colors.white;

  static const Color success = Color(0xFF58CC02);
  static const Color warning = Color(0xFFFFD93D);
  static const Color error = Color(0xFFFF6F6F);
  static const Color info = Color(0xFF55C2FF);

  static LinearGradient get primaryGradient => const LinearGradient(
        colors: [unchainGreen, unchainBlue],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get warmGradient => const LinearGradient(
        colors: [unchainYellow, unchainCoral],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get coolGradient => const LinearGradient(
        colors: [unchainBlue, unchainPurple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get sunsetGradient => const LinearGradient(
        colors: [unchainCoral, unchainPink],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}
