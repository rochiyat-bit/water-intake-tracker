import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/daily_goal.dart';

part 'daily_goal_model.g.dart';

/// Daily goal data model for Hive database
@HiveType(typeId: 1)
class DailyGoalModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final int goalAmount; // in ml

  @HiveField(3)
  final int actualAmount; // in ml

  @HiveField(4)
  final double achievementPercentage;

  @HiveField(5)
  final bool isAchieved;

  @HiveField(6)
  final int drinkCount;

  @HiveField(7)
  final DateTime updatedAt;

  const DailyGoalModel({
    required this.id,
    required this.date,
    required this.goalAmount,
    required this.actualAmount,
    required this.achievementPercentage,
    required this.isAchieved,
    required this.drinkCount,
    required this.updatedAt,
  });

  /// Convert to domain entity
  DailyGoal toEntity() {
    return DailyGoal(
      id: id,
      date: date,
      goalAmount: goalAmount,
      actualAmount: actualAmount,
      achievementPercentage: achievementPercentage,
      isAchieved: isAchieved,
      drinkCount: drinkCount,
      updatedAt: updatedAt,
    );
  }

  /// Create from domain entity
  factory DailyGoalModel.fromEntity(DailyGoal entity) {
    return DailyGoalModel(
      id: entity.id,
      date: entity.date,
      goalAmount: entity.goalAmount,
      actualAmount: entity.actualAmount,
      achievementPercentage: entity.achievementPercentage,
      isAchieved: entity.isAchieved,
      drinkCount: entity.drinkCount,
      updatedAt: entity.updatedAt,
    );
  }

  /// Create from JSON
  factory DailyGoalModel.fromJson(Map<String, dynamic> json) {
    return DailyGoalModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      goalAmount: json['goalAmount'] as int,
      actualAmount: json['actualAmount'] as int,
      achievementPercentage: (json['achievementPercentage'] as num).toDouble(),
      isAchieved: json['isAchieved'] as bool,
      drinkCount: json['drinkCount'] as int,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'goalAmount': goalAmount,
      'actualAmount': actualAmount,
      'achievementPercentage': achievementPercentage,
      'isAchieved': isAchieved,
      'drinkCount': drinkCount,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Copy with method
  DailyGoalModel copyWith({
    String? id,
    DateTime? date,
    int? goalAmount,
    int? actualAmount,
    double? achievementPercentage,
    bool? isAchieved,
    int? drinkCount,
    DateTime? updatedAt,
  }) {
    return DailyGoalModel(
      id: id ?? this.id,
      date: date ?? this.date,
      goalAmount: goalAmount ?? this.goalAmount,
      actualAmount: actualAmount ?? this.actualAmount,
      achievementPercentage:
          achievementPercentage ?? this.achievementPercentage,
      isAchieved: isAchieved ?? this.isAchieved,
      drinkCount: drinkCount ?? this.drinkCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        date,
        goalAmount,
        actualAmount,
        achievementPercentage,
        isAchieved,
        drinkCount,
        updatedAt,
      ];
}
