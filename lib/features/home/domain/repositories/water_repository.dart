import '../entities/water_intake.dart';
import '../entities/daily_goal.dart';

/// Abstract repository interface for water intake data
abstract class WaterRepository {
  /// Add a new water intake entry
  Future<void> addWaterIntake(WaterIntake intake);

  /// Update an existing water intake entry
  Future<void> updateWaterIntake(WaterIntake intake);

  /// Delete a water intake entry
  Future<void> deleteWaterIntake(String id);

  /// Get water intake by ID
  Future<WaterIntake?> getWaterIntakeById(String id);

  /// Get all water intakes for a specific date
  Future<List<WaterIntake>> getWaterIntakesForDate(DateTime date);

  /// Get all water intakes for a date range
  Future<List<WaterIntake>> getWaterIntakesForDateRange(
    DateTime startDate,
    DateTime endDate,
  );

  /// Get all water intakes
  Future<List<WaterIntake>> getAllWaterIntakes();

  /// Watch water intakes for a specific date (stream)
  Stream<List<WaterIntake>> watchWaterIntakesForDate(DateTime date);

  /// Get daily goal for a specific date
  Future<DailyGoal?> getDailyGoalForDate(DateTime date);

  /// Update daily goal
  Future<void> updateDailyGoal(DailyGoal goal);

  /// Get daily goals for date range
  Future<List<DailyGoal>> getDailyGoalsForDateRange(
    DateTime startDate,
    DateTime endDate,
  );

  /// Get total water intake amount for a date
  Future<int> getTotalIntakeForDate(DateTime date);

  /// Get drink count for a date
  Future<int> getDrinkCountForDate(DateTime date);

  /// Delete all water intakes (for testing or reset)
  Future<void> deleteAllWaterIntakes();
}
