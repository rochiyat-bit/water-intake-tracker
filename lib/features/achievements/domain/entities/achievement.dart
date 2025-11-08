import 'package:equatable/equatable.dart';

/// Achievement domain entity
class Achievement extends Equatable {
  final String id;
  final String name;
  final String description;
  final String iconName;
  final DateTime? unlockedAt;
  final bool isUnlocked;
  final int progress;
  final int target;
  final String category; // streak, goal, special, milestone

  const Achievement({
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

  /// Get progress percentage
  double get progressPercentage {
    if (target == 0) return 0.0;
    return (progress / target * 100).clamp(0.0, 100.0);
  }

  /// Check if achievement is completed
  bool get isCompleted => progress >= target;

  /// Get remaining progress to unlock
  int get remainingProgress {
    final remaining = target - progress;
    return remaining > 0 ? remaining : 0;
  }

  /// Copy with method
  Achievement copyWith({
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
    return Achievement(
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

/// Predefined achievements
class PredefinedAchievements {
  static const List<Achievement> achievements = [
    // First-time achievements
    Achievement(
      id: 'first_drop',
      name: 'First Drop',
      description: 'Log your first glass of water',
      iconName: '💧',
      isUnlocked: false,
      progress: 0,
      target: 1,
      category: 'special',
    ),

    // Daily goal achievements
    Achievement(
      id: 'goal_1_day',
      name: 'Daily Achiever',
      description: 'Reach your daily goal',
      iconName: '🎯',
      isUnlocked: false,
      progress: 0,
      target: 1,
      category: 'goal',
    ),
    Achievement(
      id: 'goal_7_days',
      name: 'Week Warrior',
      description: 'Reach your daily goal for 7 days',
      iconName: '🏆',
      isUnlocked: false,
      progress: 0,
      target: 7,
      category: 'goal',
    ),
    Achievement(
      id: 'goal_30_days',
      name: 'Monthly Master',
      description: 'Reach your daily goal for 30 days',
      iconName: '👑',
      isUnlocked: false,
      progress: 0,
      target: 30,
      category: 'goal',
    ),
    Achievement(
      id: 'goal_100_days',
      name: 'Century Champion',
      description: 'Reach your daily goal for 100 days',
      iconName: '💎',
      isUnlocked: false,
      progress: 0,
      target: 100,
      category: 'goal',
    ),

    // Streak achievements
    Achievement(
      id: 'streak_3',
      name: 'Getting Started',
      description: 'Maintain a 3-day streak',
      iconName: '🔥',
      isUnlocked: false,
      progress: 0,
      target: 3,
      category: 'streak',
    ),
    Achievement(
      id: 'streak_7',
      name: 'Week Streak',
      description: 'Maintain a 7-day streak',
      iconName: '⚡',
      isUnlocked: false,
      progress: 0,
      target: 7,
      category: 'streak',
    ),
    Achievement(
      id: 'streak_30',
      name: 'Consistency King',
      description: 'Maintain a 30-day streak',
      iconName: '🌟',
      isUnlocked: false,
      progress: 0,
      target: 30,
      category: 'streak',
    ),
    Achievement(
      id: 'streak_90',
      name: 'Hydration Hero',
      description: 'Maintain a 90-day streak',
      iconName: '🦸',
      isUnlocked: false,
      progress: 0,
      target: 90,
      category: 'streak',
    ),

    // Special achievements
    Achievement(
      id: 'early_bird',
      name: 'Early Bird',
      description: 'Drink water before 8 AM',
      iconName: '🌅',
      isUnlocked: false,
      progress: 0,
      target: 10,
      category: 'special',
    ),
    Achievement(
      id: 'night_owl',
      name: 'Night Owl',
      description: 'Drink water after 10 PM',
      iconName: '🌙',
      isUnlocked: false,
      progress: 0,
      target: 10,
      category: 'special',
    ),
    Achievement(
      id: 'perfect_week',
      name: 'Perfect Week',
      description: 'Achieve 100% goal for 7 consecutive days',
      iconName: '✨',
      isUnlocked: false,
      progress: 0,
      target: 7,
      category: 'special',
    ),

    // Milestone achievements
    Achievement(
      id: 'total_10L',
      name: '10 Liter Mark',
      description: 'Drink a total of 10 liters',
      iconName: '🌊',
      isUnlocked: false,
      progress: 0,
      target: 10000,
      category: 'milestone',
    ),
    Achievement(
      id: 'total_50L',
      name: '50 Liter Mark',
      description: 'Drink a total of 50 liters',
      iconName: '🏊',
      isUnlocked: false,
      progress: 0,
      target: 50000,
      category: 'milestone',
    ),
    Achievement(
      id: 'total_100L',
      name: '100 Liter Mark',
      description: 'Drink a total of 100 liters',
      iconName: '🌊',
      isUnlocked: false,
      progress: 0,
      target: 100000,
      category: 'milestone',
    ),
  ];
}
