import 'package:flutter/material.dart';

/// Application color palette
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primaryWaterBlue = Color(0xFF2196F3);
  static const Color secondaryLightBlue = Color(0xFF64B5F6);
  static const Color accentCyan = Color(0xFF00BCD4);

  // Status Colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);
  static const Color infoBlue = Color(0xFF2196F3);

  // Drink Type Colors
  static const Color waterBlue = Color(0xFF2196F3);
  static const Color teaBrown = Color(0xFF8D6E63);
  static const Color coffeeDarkBrown = Color(0xFF5D4037);
  static const Color juiceOrange = Color(0xFFFF9800);
  static const Color milkWhite = Color(0xFFF5F5F5);
  static const Color sportsDrinkPurple = Color(0xFF9C27B0);

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // Progress Colors
  static const Color progressLow = Color(0xFFF44336); // Red - 0-30%
  static const Color progressMedium = Color(0xFFFF9800); // Orange - 31-60%
  static const Color progressGood = Color(0xFF2196F3); // Blue - 61-99%
  static const Color progressComplete = Color(0xFF4CAF50); // Green - 100%+

  // Background Colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Card Colors
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF2C2C2C);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  // Achievement Badge Colors
  static const Color bronzeBadge = Color(0xFFCD7F32);
  static const Color silverBadge = Color(0xFFC0C0C0);
  static const Color goldBadge = Color(0xFFFFD700);
  static const Color platinumBadge = Color(0xFFE5E4E2);

  // Gradient Colors
  static const LinearGradient waterGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2196F3),
      Color(0xFF64B5F6),
      Color(0xFF00BCD4),
    ],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4CAF50),
      Color(0xFF81C784),
    ],
  );

  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF9800),
      Color(0xFFFFB74D),
    ],
  );

  // Shadow Colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x4D000000);

  /// Get progress color based on percentage
  static Color getProgressColor(double percentage) {
    if (percentage < 30) {
      return progressLow;
    } else if (percentage < 60) {
      return progressMedium;
    } else if (percentage < 100) {
      return progressGood;
    } else {
      return progressComplete;
    }
  }

  /// Get drink color by type
  static Color getDrinkColor(String drinkType) {
    switch (drinkType.toLowerCase()) {
      case 'water':
        return waterBlue;
      case 'tea':
        return teaBrown;
      case 'coffee':
        return coffeeDarkBrown;
      case 'juice':
        return juiceOrange;
      case 'milk':
        return milkWhite;
      case 'sports':
        return sportsDrinkPurple;
      default:
        return primaryWaterBlue;
    }
  }

  /// Get achievement badge color by level
  static Color getAchievementColor(int level) {
    if (level >= 90) return platinumBadge;
    if (level >= 60) return goldBadge;
    if (level >= 30) return silverBadge;
    return bronzeBadge;
  }
}
