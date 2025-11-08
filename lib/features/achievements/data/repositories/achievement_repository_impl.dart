import '../../domain/entities/achievement.dart';
import '../../domain/repositories/achievement_repository.dart';
import '../datasources/achievement_local_datasource.dart';
import '../models/achievement_model.dart';
import '../../../home/data/datasources/local_datasource.dart';
import '../../../../core/utils/date_utils.dart' as date_utils;

/// Implementation of AchievementRepository using local data source
class AchievementRepositoryImpl implements AchievementRepository {
  final AchievementLocalDataSource _localDataSource;
  final WaterLocalDataSource _waterLocalDataSource;

  AchievementRepositoryImpl(
    this._localDataSource,
    this._waterLocalDataSource,
  );

  @override
  Future<List<Achievement>> getAllAchievements() async {
    final models = _localDataSource.getAllAchievements();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Achievement?> getAchievementById(String id) async {
    final model = _localDataSource.getAchievementById(id);
    return model?.toEntity();
  }

  @override
  Future<List<Achievement>> getUnlockedAchievements() async {
    final models = _localDataSource.getUnlockedAchievements();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Achievement>> getLockedAchievements() async {
    final models = _localDataSource.getLockedAchievements();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Achievement>> getAchievementsByCategory(String category) async {
    final models = _localDataSource.getAchievementsByCategory(category);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> updateAchievement(Achievement achievement) async {
    final model = AchievementModel.fromEntity(achievement);
    await _localDataSource.updateAchievement(model);
  }

  @override
  Future<void> unlockAchievement(String id) async {
    await _localDataSource.unlockAchievement(id);
  }

  @override
  Future<void> updateAchievementProgress(String id, int progress) async {
    await _localDataSource.updateAchievementProgress(id, progress);
  }

  @override
  Future<void> initializeDefaultAchievements() async {
    // Already handled in local data source initialization
  }

  @override
  Stream<List<Achievement>> watchAchievements() {
    return _localDataSource
        .watchAchievements()
        .map((models) => models.map((model) => model.toEntity()).toList());
  }

  @override
  Future<int> getCurrentStreak() async {
    int streak = 0;
    DateTime currentDate = date_utils.DateUtils.today;

    // Check backwards from today
    while (true) {
      final goal = _waterLocalDataSource.getDailyGoalForDate(currentDate);
      if (goal != null && goal.isAchieved) {
        streak++;
        currentDate = currentDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  @override
  Future<int> getLongestStreak() async {
    int longestStreak = 0;
    int currentStreak = 0;

    // Get all goals and sort by date
    final allGoals = _waterLocalDataSource
        .getDailyGoalsForDateRange(
          DateTime(2020, 1, 1), // Far past date
          DateTime.now(),
        )
        .where((goal) => goal.isAchieved)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    DateTime? lastDate;

    for (final goal in allGoals) {
      if (lastDate == null) {
        currentStreak = 1;
      } else {
        final daysDifference = goal.date.difference(lastDate).inDays;
        if (daysDifference == 1) {
          currentStreak++;
        } else {
          currentStreak = 1;
        }
      }

      if (currentStreak > longestStreak) {
        longestStreak = currentStreak;
      }

      lastDate = goal.date;
    }

    return longestStreak;
  }

  @override
  Future<int> getTotalWaterConsumed() async {
    final allIntakes = _waterLocalDataSource.getAllWaterIntakes();
    return allIntakes.fold<int>(0, (sum, intake) => sum + intake.amount);
  }
}
