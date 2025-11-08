import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user_settings.dart';

part 'user_settings_model.g.dart';

/// User settings data model for Hive database
@HiveType(typeId: 2)
class UserSettingsModel extends Equatable {
  @HiveField(0)
  final int dailyGoal; // in ml

  @HiveField(1)
  final String unit; // ml, L, oz, cups

  @HiveField(2)
  final double weight; // in kg

  @HiveField(3)
  final double? height; // in cm (optional)

  @HiveField(4)
  final int age;

  @HiveField(5)
  final String gender; // male, female, other

  @HiveField(6)
  final String activityLevel; // sedentary, moderate, active, very_active

  @HiveField(7)
  final String wakeUpTime; // HH:mm

  @HiveField(8)
  final String sleepTime; // HH:mm

  @HiveField(9)
  final bool reminderEnabled;

  @HiveField(10)
  final int reminderInterval; // in minutes

  @HiveField(11)
  final List<String> reminderTimes; // List of HH:mm

  @HiveField(12)
  final String? quietHoursStart; // HH:mm

  @HiveField(13)
  final String? quietHoursEnd; // HH:mm

  @HiveField(14)
  final String themeMode; // light, dark, system

  @HiveField(15)
  final List<int> selectedCupSizes; // in ml

  @HiveField(16)
  final String notificationSound;

  @HiveField(17)
  final int firstDayOfWeek; // 0-6 (Monday-Sunday)

  @HiveField(18)
  final String language; // en, id, etc.

  const UserSettingsModel({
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

  /// Convert to domain entity
  UserSettings toEntity() {
    return UserSettings(
      dailyGoal: dailyGoal,
      unit: unit,
      weight: weight,
      height: height,
      age: age,
      gender: gender,
      activityLevel: activityLevel,
      wakeUpTime: wakeUpTime,
      sleepTime: sleepTime,
      reminderEnabled: reminderEnabled,
      reminderInterval: reminderInterval,
      reminderTimes: reminderTimes,
      quietHoursStart: quietHoursStart,
      quietHoursEnd: quietHoursEnd,
      themeMode: themeMode,
      selectedCupSizes: selectedCupSizes,
      notificationSound: notificationSound,
      firstDayOfWeek: firstDayOfWeek,
      language: language,
    );
  }

  /// Create from domain entity
  factory UserSettingsModel.fromEntity(UserSettings entity) {
    return UserSettingsModel(
      dailyGoal: entity.dailyGoal,
      unit: entity.unit,
      weight: entity.weight,
      height: entity.height,
      age: entity.age,
      gender: entity.gender,
      activityLevel: entity.activityLevel,
      wakeUpTime: entity.wakeUpTime,
      sleepTime: entity.sleepTime,
      reminderEnabled: entity.reminderEnabled,
      reminderInterval: entity.reminderInterval,
      reminderTimes: entity.reminderTimes,
      quietHoursStart: entity.quietHoursStart,
      quietHoursEnd: entity.quietHoursEnd,
      themeMode: entity.themeMode,
      selectedCupSizes: entity.selectedCupSizes,
      notificationSound: entity.notificationSound,
      firstDayOfWeek: entity.firstDayOfWeek,
      language: entity.language,
    );
  }

  /// Default settings
  factory UserSettingsModel.defaultSettings() {
    return const UserSettingsModel(
      dailyGoal: 2000,
      unit: 'ml',
      weight: 70.0,
      height: null,
      age: 30,
      gender: 'other',
      activityLevel: 'moderate',
      wakeUpTime: '07:00',
      sleepTime: '22:00',
      reminderEnabled: true,
      reminderInterval: 60,
      reminderTimes: [],
      quietHoursStart: '22:00',
      quietHoursEnd: '07:00',
      themeMode: 'system',
      selectedCupSizes: [100, 200, 250, 330, 500, 750],
      notificationSound: 'default',
      firstDayOfWeek: 1,
      language: 'en',
    );
  }

  /// Create from JSON
  factory UserSettingsModel.fromJson(Map<String, dynamic> json) {
    return UserSettingsModel(
      dailyGoal: json['dailyGoal'] as int,
      unit: json['unit'] as String,
      weight: (json['weight'] as num).toDouble(),
      height: json['height'] != null ? (json['height'] as num).toDouble() : null,
      age: json['age'] as int,
      gender: json['gender'] as String,
      activityLevel: json['activityLevel'] as String,
      wakeUpTime: json['wakeUpTime'] as String,
      sleepTime: json['sleepTime'] as String,
      reminderEnabled: json['reminderEnabled'] as bool,
      reminderInterval: json['reminderInterval'] as int,
      reminderTimes: (json['reminderTimes'] as List).cast<String>(),
      quietHoursStart: json['quietHoursStart'] as String?,
      quietHoursEnd: json['quietHoursEnd'] as String?,
      themeMode: json['themeMode'] as String,
      selectedCupSizes: (json['selectedCupSizes'] as List).cast<int>(),
      notificationSound: json['notificationSound'] as String,
      firstDayOfWeek: json['firstDayOfWeek'] as int,
      language: json['language'] as String,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'dailyGoal': dailyGoal,
      'unit': unit,
      'weight': weight,
      'height': height,
      'age': age,
      'gender': gender,
      'activityLevel': activityLevel,
      'wakeUpTime': wakeUpTime,
      'sleepTime': sleepTime,
      'reminderEnabled': reminderEnabled,
      'reminderInterval': reminderInterval,
      'reminderTimes': reminderTimes,
      'quietHoursStart': quietHoursStart,
      'quietHoursEnd': quietHoursEnd,
      'themeMode': themeMode,
      'selectedCupSizes': selectedCupSizes,
      'notificationSound': notificationSound,
      'firstDayOfWeek': firstDayOfWeek,
      'language': language,
    };
  }

  /// Copy with method
  UserSettingsModel copyWith({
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
    return UserSettingsModel(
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
