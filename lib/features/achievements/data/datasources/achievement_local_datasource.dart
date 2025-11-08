import 'package:hive_flutter/hive_flutter.dart';
import '../models/achievement_model.dart';
import '../../domain/entities/achievement.dart';
import '../../../../core/constants/app_constants.dart';

/// Local data source for achievements using Hive
class AchievementLocalDataSource {
  late Box<AchievementModel> _achievementBox;

  /// Initialize data source
  Future<void> initialize() async {
    _achievementBox = await Hive.openBox<AchievementModel>(
      AppConstants.achievementsBoxName,
    );

    // Initialize default achievements if box is empty
    if (_achievementBox.isEmpty) {
      await _initializeDefaultAchievements();
    }
  }

  /// Initialize default achievements
  Future<void> _initializeDefaultAchievements() async {
    for (final achievement in PredefinedAchievements.achievements) {
      final model = AchievementModel.fromEntity(achievement);
      await _achievementBox.put(achievement.id, model);
    }
  }

  /// Get all achievements
  List<AchievementModel> getAllAchievements() {
    return _achievementBox.values.toList()
      ..sort((a, b) {
        // Sort by unlocked status first, then by progress
        if (a.isUnlocked != b.isUnlocked) {
          return a.isUnlocked ? -1 : 1;
        }
        return b.progressPercentage.compareTo(a.progressPercentage);
      });
  }

  /// Get achievement by ID
  AchievementModel? getAchievementById(String id) {
    return _achievementBox.get(id);
  }

  /// Get unlocked achievements
  List<AchievementModel> getUnlockedAchievements() {
    return _achievementBox.values.where((a) => a.isUnlocked).toList()
      ..sort((a, b) => (b.unlockedAt ?? DateTime.now())
          .compareTo(a.unlockedAt ?? DateTime.now()));
  }

  /// Get locked achievements
  List<AchievementModel> getLockedAchievements() {
    return _achievementBox.values.where((a) => !a.isUnlocked).toList()
      ..sort((a, b) => b.progressPercentage.compareTo(a.progressPercentage));
  }

  /// Get achievements by category
  List<AchievementModel> getAchievementsByCategory(String category) {
    return _achievementBox.values
        .where((a) => a.category == category)
        .toList()
      ..sort((a, b) {
        if (a.isUnlocked != b.isUnlocked) {
          return a.isUnlocked ? -1 : 1;
        }
        return b.progressPercentage.compareTo(a.progressPercentage);
      });
  }

  /// Update achievement
  Future<void> updateAchievement(AchievementModel achievement) async {
    await _achievementBox.put(achievement.id, achievement);
  }

  /// Unlock achievement
  Future<void> unlockAchievement(String id) async {
    final achievement = _achievementBox.get(id);
    if (achievement != null && !achievement.isUnlocked) {
      final updated = achievement.copyWith(
        isUnlocked: true,
        unlockedAt: DateTime.now(),
        progress: achievement.target,
      );
      await _achievementBox.put(id, updated);
    }
  }

  /// Update achievement progress
  Future<void> updateAchievementProgress(String id, int progress) async {
    final achievement = _achievementBox.get(id);
    if (achievement != null) {
      final updated = achievement.copyWith(progress: progress);
      await _achievementBox.put(id, updated);

      // Auto-unlock if target reached
      if (progress >= achievement.target && !achievement.isUnlocked) {
        await unlockAchievement(id);
      }
    }
  }

  /// Watch achievements
  Stream<List<AchievementModel>> watchAchievements() {
    return _achievementBox.watch().map((_) => getAllAchievements());
  }

  /// Reset all achievements
  Future<void> resetAchievements() async {
    await _achievementBox.clear();
    await _initializeDefaultAchievements();
  }

  /// Close box
  Future<void> close() async {
    await _achievementBox.close();
  }
}
