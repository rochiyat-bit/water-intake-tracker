import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/achievement.dart';

part 'achievement_model.g.dart';

/// Achievement data model for Hive database
@HiveType(typeId: 3)
class AchievementModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String iconName;

  @HiveField(4)
  final DateTime? unlockedAt;

  @HiveField(5)
  final bool isUnlocked;

  @HiveField(6)
  final int progress;

  @HiveField(7)
  final int target;

  @HiveField(8)
  final String category; // streak, goal, special, milestone

  const AchievementModel({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    this.unlockedAt,
    required this.isUnlocked,
    required this.progress,
    required this.target,
    required this.category,
  });

  /// Convert to domain entity
  Achievement toEntity() {
    return Achievement(
      id: id,
      name: name,
      description: description,
      iconName: iconName,
      unlockedAt: unlockedAt,
      isUnlocked: isUnlocked,
      progress: progress,
      target: target,
      category: category,
    );
  }

  /// Create from domain entity
  factory AchievementModel.fromEntity(Achievement entity) {
    return AchievementModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      iconName: entity.iconName,
      unlockedAt: entity.unlockedAt,
      isUnlocked: entity.isUnlocked,
      progress: entity.progress,
      target: entity.target,
      category: entity.category,
    );
  }

  /// Create from JSON
  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      iconName: json['iconName'] as String,
      unlockedAt: json['unlockedAt'] != null
          ? DateTime.parse(json['unlockedAt'] as String)
          : null,
      isUnlocked: json['isUnlocked'] as bool,
      progress: json['progress'] as int,
      target: json['target'] as int,
      category: json['category'] as String,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconName': iconName,
      'unlockedAt': unlockedAt?.toIso8601String(),
      'isUnlocked': isUnlocked,
      'progress': progress,
      'target': target,
      'category': category,
    };
  }

  /// Copy with method
  AchievementModel copyWith({
    String? id,
    String? name,
    String? description,
    String? iconName,
    DateTime? unlockedAt,
    bool? isUnlocked,
    int? progress,
    int? target,
    String? category,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      progress: progress ?? this.progress,
      target: target ?? this.target,
      category: category ?? this.category,
    );
  }

  /// Get progress percentage
  double get progressPercentage {
    if (target == 0) return 0.0;
    return (progress / target * 100).clamp(0.0, 100.0);
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        iconName,
        unlockedAt,
        isUnlocked,
        progress,
        target,
        category,
      ];
}
