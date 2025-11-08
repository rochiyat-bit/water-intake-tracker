import 'package:equatable/equatable.dart';

/// Daily goal domain entity
class DailyGoal extends Equatable {
  final String id;
  final DateTime date;
  final int goalAmount; // in ml
  final int actualAmount; // in ml
  final double achievementPercentage;
  final bool isAchieved;
  final int drinkCount;
  final DateTime updatedAt;

  const DailyGoal({
    required this.id,
    required this.date,
    required this.goalAmount,
    required this.actualAmount,
    required this.achievementPercentage,
    required this.isAchieved,
    required this.drinkCount,
    required this.updatedAt,
  });

  /// Get remaining amount to reach goal
  int get remainingAmount {
    final remaining = goalAmount - actualAmount;
    return remaining > 0 ? remaining : 0;
  }

  /// Check if goal is exceeded
  bool get isExceeded => actualAmount > goalAmount;

  /// Get excess amount
  int get excessAmount {
    final excess = actualAmount - goalAmount;
    return excess > 0 ? excess : 0;
  }

  /// Copy with method
  DailyGoal copyWith({
    String? id,
    DateTime? date,
    int? goalAmount,
    int? actualAmount,
    double? achievementPercentage,
    bool? isAchieved,
    int? drinkCount,
    DateTime? updatedAt,
  }) {
    return DailyGoal(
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
