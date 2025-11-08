import '../entities/achievement.dart';

/// Abstract repository interface for achievements
abstract class AchievementRepository {
  /// Get all achievements
  Future<List<Achievement>> getAllAchievements();

  /// Get achievement by ID
  Future<Achievement?> getAchievementById(String id);

  /// Get unlocked achievements
  Future<List<Achievement>> getUnlockedAchievements();

  /// Get locked achievements
  Future<List<Achievement>> getLockedAchievements();

  /// Get achievements by category
  Future<List<Achievement>> getAchievementsByCategory(String category);

  /// Update achievement
  Future<void> updateAchievement(Achievement achievement);

  /// Unlock achievement
  Future<void> unlockAchievement(String id);

  /// Update achievement progress
  Future<void> updateAchievementProgress(String id, int progress);

  /// Initialize default achievements
  Future<void> initializeDefaultAchievements();

  /// Watch achievements (stream)
  Stream<List<Achievement>> watchAchievements();

  /// Get current streak
  Future<int> getCurrentStreak();

  /// Get longest streak
  Future<int> getLongestStreak();

  /// Get total water consumed (for milestone achievements)
  Future<int> getTotalWaterConsumed();
}
