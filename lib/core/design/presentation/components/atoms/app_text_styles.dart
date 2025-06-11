import 'package:flutter/material.dart';

class AppTextStyles {
  static const displayLarge = TextStyle(fontSize: 57, height: 1.15);
  static const displayMedium = TextStyle(fontSize: 45, height: 1.15);
  static const displaySmall = TextStyle(fontSize: 36, height: 1.15);

  // Headline Font
  static const headlineLarge = TextStyle(fontSize: 32, height: 1.15);
  static const headlineMedium = TextStyle(fontSize: 28, height: 1.15);
  static const headlineSmall = TextStyle(fontSize: 24, height: 1.15);

  // Title Font
  static const titleLarge = TextStyle(fontSize: 18, height: 1.15);
  static const titleMedium = TextStyle(fontSize: 16, height: 1.15);
  static const titleSmall = TextStyle(fontSize: 14, height: 1.15);

  // Label Font
  static const labelLarge = TextStyle(fontSize: 14, height: 1);
  static const labelMedium = TextStyle(fontSize: 12, height: 1);
  static const labelSmall = TextStyle(fontSize: 11, height: 1);

  // body
  static const bodyLarge = TextStyle(fontSize: 16, height: 1.2);
  static const bodyMedium = TextStyle(fontSize: 14, height: 1.2);
  static const bodySmall = TextStyle(fontSize: 12, height: 1.2);
}

extension BoldTextStyle on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);
}
