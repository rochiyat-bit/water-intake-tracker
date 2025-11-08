import 'package:flutter/material.dart';

/// Preset drink types with their properties
class DrinkPreset {
  final String id;
  final String name;
  final String icon;
  final Color color;
  final int defaultAmount;
  final bool hasCaffeine;

  const DrinkPreset({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.defaultAmount,
    this.hasCaffeine = false,
  });
}

class DrinkPresets {
  DrinkPresets._();

  static const List<DrinkPreset> defaults = [
    DrinkPreset(
      id: 'water',
      name: 'Water',
      icon: '💧',
      color: Color(0xFF2196F3),
      defaultAmount: 250,
    ),
    DrinkPreset(
      id: 'tea',
      name: 'Tea',
      icon: '🍵',
      color: Color(0xFF8D6E63),
      defaultAmount: 200,
      hasCaffeine: true,
    ),
    DrinkPreset(
      id: 'coffee',
      name: 'Coffee',
      icon: '☕',
      color: Color(0xFF5D4037),
      defaultAmount: 200,
      hasCaffeine: true,
    ),
    DrinkPreset(
      id: 'juice',
      name: 'Juice',
      icon: '🧃',
      color: Color(0xFFFF9800),
      defaultAmount: 250,
    ),
    DrinkPreset(
      id: 'milk',
      name: 'Milk',
      icon: '🥛',
      color: Color(0xFFEEEEEE),
      defaultAmount: 250,
    ),
    DrinkPreset(
      id: 'sports',
      name: 'Sports Drink',
      icon: '🥤',
      color: Color(0xFF9C27B0),
      defaultAmount: 500,
    ),
  ];

  static DrinkPreset getById(String id) {
    return defaults.firstWhere(
      (preset) => preset.id == id,
      orElse: () => defaults[0], // Default to water
    );
  }

  static Color getColorById(String id) {
    return getById(id).color;
  }

  static String getIconById(String id) {
    return getById(id).icon;
  }

  static String getNameById(String id) {
    return getById(id).name;
  }
}

/// Preset cup sizes in milliliters
class CupSizePresets {
  CupSizePresets._();

  static const Map<String, int> sizes = {
    'Small Glass': 100,
    'Half Glass': 125,
    'Glass': 250,
    'Large Glass': 330,
    'Bottle': 500,
    'Large Bottle': 750,
    'Mega Bottle': 1000,
  };

  static const List<int> quickAddSizes = [100, 200, 250, 330, 500, 750];

  static String getSizeName(int ml) {
    final entry = sizes.entries.firstWhere(
      (entry) => entry.value == ml,
      orElse: () => MapEntry('Custom', ml),
    );
    return entry.key;
  }
}
