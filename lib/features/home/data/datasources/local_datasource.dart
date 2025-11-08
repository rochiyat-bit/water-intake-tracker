import 'package:hive_flutter/hive_flutter.dart';
import '../models/water_intake_model.dart';
import '../models/daily_goal_model.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/date_utils.dart' as date_utils;

/// Local data source for water intake and goals using Hive
class WaterLocalDataSource {
  late Box<WaterIntakeModel> _waterIntakeBox;
  late Box<DailyGoalModel> _dailyGoalBox;

  /// Initialize data source
  Future<void> initialize() async {
    _waterIntakeBox = await Hive.openBox<WaterIntakeModel>(
      AppConstants.waterIntakeBoxName,
    );
    _dailyGoalBox = await Hive.openBox<DailyGoalModel>(
      AppConstants.dailyGoalBoxName,
    );
  }

  /// Add water intake
  Future<void> addWaterIntake(WaterIntakeModel intake) async {
    await _waterIntakeBox.put(intake.id, intake);
  }

  /// Update water intake
  Future<void> updateWaterIntake(WaterIntakeModel intake) async {
    await _waterIntakeBox.put(intake.id, intake);
  }

  /// Delete water intake
  Future<void> deleteWaterIntake(String id) async {
    await _waterIntakeBox.delete(id);
  }

  /// Get water intake by ID
  WaterIntakeModel? getWaterIntakeById(String id) {
    return _waterIntakeBox.get(id);
  }

  /// Get water intakes for a specific date
  List<WaterIntakeModel> getWaterIntakesForDate(DateTime date) {
    final dateString = date_utils.DateUtils.formatDate(date);
    return _waterIntakeBox.values
        .where((intake) =>
            !intake.isDeleted &&
            date_utils.DateUtils.formatDate(intake.date) == dateString)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get water intakes for date range
  List<WaterIntakeModel> getWaterIntakesForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    final start = date_utils.DateUtils.startOfDay(startDate);
    final end = date_utils.DateUtils.endOfDay(endDate);

    return _waterIntakeBox.values
        .where((intake) =>
            !intake.isDeleted &&
            intake.date.isAfter(start.subtract(const Duration(seconds: 1))) &&
            intake.date.isBefore(end.add(const Duration(seconds: 1))))
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Get all water intakes
  List<WaterIntakeModel> getAllWaterIntakes() {
    return _waterIntakeBox.values
        .where((intake) => !intake.isDeleted)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  /// Watch water intakes for a specific date
  Stream<List<WaterIntakeModel>> watchWaterIntakesForDate(DateTime date) {
    return _waterIntakeBox.watch().map((_) => getWaterIntakesForDate(date));
  }

  /// Get daily goal for a specific date
  DailyGoalModel? getDailyGoalForDate(DateTime date) {
    final dateString = date_utils.DateUtils.formatDate(date);
    return _dailyGoalBox.get(dateString);
  }

  /// Update daily goal
  Future<void> updateDailyGoal(DailyGoalModel goal) async {
    final dateString = date_utils.DateUtils.formatDate(goal.date);
    await _dailyGoalBox.put(dateString, goal);
  }

  /// Get daily goals for date range
  List<DailyGoalModel> getDailyGoalsForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    final dates = date_utils.DateUtils.getDateRange(startDate, endDate);
    final goals = <DailyGoalModel>[];

    for (final date in dates) {
      final dateString = date_utils.DateUtils.formatDate(date);
      final goal = _dailyGoalBox.get(dateString);
      if (goal != null) {
        goals.add(goal);
      }
    }

    return goals;
  }

  /// Get total water intake amount for a date
  int getTotalIntakeForDate(DateTime date) {
    final intakes = getWaterIntakesForDate(date);
    return intakes.fold<int>(0, (sum, intake) => sum + intake.amount);
  }

  /// Get drink count for a date
  int getDrinkCountForDate(DateTime date) {
    return getWaterIntakesForDate(date).length;
  }

  /// Delete all water intakes
  Future<void> deleteAllWaterIntakes() async {
    await _waterIntakeBox.clear();
  }

  /// Delete all daily goals
  Future<void> deleteAllDailyGoals() async {
    await _dailyGoalBox.clear();
  }

  /// Close boxes
  Future<void> close() async {
    await _waterIntakeBox.close();
    await _dailyGoalBox.close();
  }
}
