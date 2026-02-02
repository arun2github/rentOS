import 'package:flutter/material.dart';

/// App color palette - Elegant Real Estate Minimalist Theme
class AppColors {
  AppColors._();

  // Primary Colors - Warm Beige/Brown
  static const Color primary = Color(0xFF8B7355);
  static const Color primaryLight = Color(0xFFA68968);
  static const Color primaryDark = Color(0xFF6B5744);

  // Accent Colors - Soft Brown
  static const Color accent = Color(0xFF5D4E37);
  static const Color accentLight = Color(0xFF7D6E57);
  static const Color accentDark = Color(0xFF4A3E2C);

  // Background Colors - Elegant Neutrals
  static const Color background = Color(0xFFF5F1ED);
  static const Color surface = Color(0xFFFFFFFB);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color beige = Color(0xFFE8DFD8);
  static const Color cream = Color(0xFFF8F5F2);

  // Text Colors
  static const Color textPrimary = Color(0xFF2C2520);
  static const Color textSecondary = Color(0xFF7D7469);
  static const Color textTertiary = Color(0xFFA39A91);

  // Semantic Colors - Muted tones
  static const Color success = Color(0xFF6B8E6F);
  static const Color successLight = Color(0xFF8FAF92);
  static const Color error = Color(0xFFC97C7C);
  static const Color errorLight = Color(0xFFDB9999);
  static const Color warning = Color(0xFFD4A574);
  static const Color warningLight = Color(0xFFE5C199);
  static const Color info = Color(0xFF7A92A8);
  static const Color infoLight = Color(0xFF9FAFC4);

  // UI Elements
  static const Color border = Color(0xFFE0D5CC);
  static const Color divider = Color(0xFFEFE8E1);
  static const Color shadow = Color(0x14000000);

  // Rating & Featured
  static const Color star = Color(0xFFD4AF37);
  static const Color featured = Color(0xFF8B7355);

  // Icon Colors (for backward compatibility)
  static const Color iconPrimary = textPrimary;
  static const Color iconSecondary = textSecondary;

  // Glass effect colors (for backward compatibility)
  static const Color glass = Color(0xF5FFFFFF);
  static const Color glassStroke = Color(0x33FFFFFF);

  // Simple subtle gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF8B7355), Color(0xFFA68968)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFFF5F1ED), Color(0xFFFFFFFF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF6B8E6F), Color(0xFF8FAF92)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFD4A574), Color(0xFFE5C199)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF5D4E37), Color(0xFF7D6E57)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
