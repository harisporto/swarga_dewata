import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFB5451B);
  static const Color primaryDark = Color(0xFF8B2E0D);
  static const Color primaryLight = Color(0xFFD4622A);

  static const Color secondary = Color(0xFFD4A853);
  static const Color secondaryDark = Color(0xFFAF8530);
  static const Color secondaryLight = Color(0xFFEBC97A);

  static const Color accent = Color(0xFF2D6A4F);
  static const Color accentLight = Color(0xFF52B788);

  static const Color backgroundLight = Color(0xFFFFF8EE);
  static const Color backgroundCard = Color(0xFFFFF3E0);
  static const Color backgroundDark = Color(0xFF1A0F00);

  static const Color textPrimary = Color(0xFF1C0F00);
  static const Color textSecondary = Color(0xFF5C3D1E);
  static const Color textHint = Color(0xFF9E7A5A);
  static const Color textLight = Color(0xFFFFF8EE);

  static const Color batikGold = Color(0xFFCDA84C);
  static const Color batikBrown = Color(0xFF6B3A2A);
  static const Color batikRed = Color(0xFFC0392B);
  static const Color templeGray = Color(0xFF7D6B5E);
  static const Color oceanBlue = Color(0xFF1B6CA8);
  static const Color riceGreen = Color(0xFF4A7C59);

  static const Color success = Color(0xFF2D6A4F);
  static const Color error = Color(0xFFC0392B);
  static const Color warning = Color(0xFFD4A853);
  static const Color info = Color(0xFF1B6CA8);

  static const Color divider = Color(0xFFE8D5C0);
  static const Color shadow = Color(0x40000000);
  static const Color overlay = Color(0x80000000);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary, primaryLight],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondaryDark, secondary, secondaryLight],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundLight, Color(0xFFFFEDD5)],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xCC1A0F00)],
  );
}