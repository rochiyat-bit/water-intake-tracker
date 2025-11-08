import 'package:equatable/equatable.dart';

/// User settings domain entity
class UserSettings extends Equatable {
  final int dailyGoal; // in ml
  final String unit; // ml, L, oz, cups
  final double weight; // in kg
  final double? height; // in cm (optional)
  final int age;
  final String gender; // male, female, other
  final String activityLevel; // sedentary, moderate, active, very_active
  final String wakeUpTime; // HH:mm
  final String sleepTime; // HH:mm
  final bool reminderEnabled;
  final int reminderInterval; // in minutes
  final List<String> reminderTimes; // List of HH:mm
  final String? quietHoursStart; // HH:mm
  final String? quietHoursEnd; // HH:mm
  final String themeMode; // light, dark, system
  final List<int> selectedCupSizes; // in ml
  final String notificationSound;
  final int firstDayOfWeek; // 0-6 (Monday-Sunday)
  final String language; // en, id, etc.

  const UserSettings({
    required this.dailyGoal,
    required this.unit,
    required this.weight,
    this.height,
    required this.age,
    required this.gender,
    required this.activityLevel,
    required this.wakeUpTime,
    required this.sleepTime,
    required this.reminderEnabled,
    required this.reminderInterval,
    required this.reminderTimes,
    this.quietHoursStart,
    this.quietHoursEnd,
    required this.themeMode,
    required this.selectedCupSizes,
    required this.notificationSound,
    required this.firstDayOfWeek,
    required this.language,
  });

  /// Calculate recommended daily goal based on weight and activity level
  static int calculateRecommendedGoal({
    required double weight,
    required String activityLevel,
  }) {
    const baseMultiplier = 35; // ml per kg
    final activityMultipliers = {
      'sedentary': 1.0,
      'moderate': 1.1,
      'active': 1.2,
      'very_active': 1.3,
    };

    final multiplier = activityMultipliers[activityLevel] ?? 1.0;
    final recommendedGoal = (weight * baseMultiplier * multiplier).round();

    // Round to nearest 100ml
    return (recommendedGoal / 100).round() * 100;
  }

  /// Copy with method
  UserSettings copyWith({
    int? dailyGoal,
    String? unit,
    double? weight,
    double? height,
    int? age,
    String? gender,
    String? activityLevel,
    String? wakeUpTime,
    String? sleepTime,
    bool? reminderEnabled,
    int? reminderInterval,
    List<String>? reminderTimes,
    String? quietHoursStart,
    String? quietHoursEnd,
    String? themeMode,
    List<int>? selectedCupSizes,
    String? notificationSound,
    int? firstDayOfWeek,
    String? language,
  }) {
    return UserSettings(
      dailyGoal: dailyGoal ?? this.dailyGoal,
      unit: unit ?? this.unit,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      activityLevel: activityLevel ?? this.activityLevel,
      wakeUpTime: wakeUpTime ?? this.wakeUpTime,
      sleepTime: sleepTime ?? this.sleepTime,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderInterval: reminderInterval ?? this.reminderInterval,
      reminderTimes: reminderTimes ?? this.reminderTimes,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
      themeMode: themeMode ?? this.themeMode,
      selectedCupSizes: selectedCupSizes ?? this.selectedCupSizes,
      notificationSound: notificationSound ?? this.notificationSound,
      firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => [
        dailyGoal,
        unit,
        weight,
        height,
        age,
        gender,
        activityLevel,
        wakeUpTime,
        sleepTime,
        reminderEnabled,
        reminderInterval,
        reminderTimes,
        quietHoursStart,
        quietHoursEnd,
        themeMode,
        selectedCupSizes,
        notificationSound,
        firstDayOfWeek,
        language,
      ];
}
