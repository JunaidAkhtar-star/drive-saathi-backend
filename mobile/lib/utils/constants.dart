import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFFFC107); // yellow
  static const Color primaryDark = Color(0xFF212121); // almost black
  static const Color background = Color(0xFFF5F5F5);
  static const Color accent = Color(0xFF00BCD4); // cyan
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Colors.white;
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.textDark,
  );

  static const TextStyle chip = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textLight,
  );
}
