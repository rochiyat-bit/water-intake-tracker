import '../../domain/entities/water_intake.dart';
import '../../domain/entities/daily_goal.dart';
import '../../domain/repositories/water_repository.dart';
import '../datasources/local_datasource.dart';
import '../models/water_intake_model.dart';
import '../models/daily_goal_model.dart';

/// Implementation of WaterRepository using local data source
class WaterRepositoryImpl implements WaterRepository {
  final WaterLocalDataSource _localDataSource;

  WaterRepositoryImpl(this._localDataSource);

  @override
  Future<void> addWaterIntake(WaterIntake intake) async {
    final model = WaterIntakeModel.fromEntity(intake);
    await _localDataSource.addWaterIntake(model);
  }

  @override
  Future<void> updateWaterIntake(WaterIntake intake) async {
    final model = WaterIntakeModel.fromEntity(intake);
    await _localDataSource.updateWaterIntake(model);
  }

  @override
  Future<void> deleteWaterIntake(String id) async {
    await _localDataSource.deleteWaterIntake(id);
  }

  @override
  Future<WaterIntake?> getWaterIntakeById(String id) async {
    final model = _localDataSource.getWaterIntakeById(id);
    return model?.toEntity();
  }

  @override
  Future<List<WaterIntake>> getWaterIntakesForDate(DateTime date) async {
    final models = _localDataSource.getWaterIntakesForDate(date);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<WaterIntake>> getWaterIntakesForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final models =
        _localDataSource.getWaterIntakesForDateRange(startDate, endDate);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<WaterIntake>> getAllWaterIntakes() async {
    final models = _localDataSource.getAllWaterIntakes();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Stream<List<WaterIntake>> watchWaterIntakesForDate(DateTime date) {
    return _localDataSource
        .watchWaterIntakesForDate(date)
        .map((models) => models.map((model) => model.toEntity()).toList());
  }

  @override
  Future<DailyGoal?> getDailyGoalForDate(DateTime date) async {
    final model = _localDataSource.getDailyGoalForDate(date);
    return model?.toEntity();
  }

  @override
  Future<void> updateDailyGoal(DailyGoal goal) async {
    final model = DailyGoalModel.fromEntity(goal);
    await _localDataSource.updateDailyGoal(model);
  }

  @override
  Future<List<DailyGoal>> getDailyGoalsForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final models =
        _localDataSource.getDailyGoalsForDateRange(startDate, endDate);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<int> getTotalIntakeForDate(DateTime date) async {
    return _localDataSource.getTotalIntakeForDate(date);
  }

  @override
  Future<int> getDrinkCountForDate(DateTime date) async {
    return _localDataSource.getDrinkCountForDate(date);
  }

  @override
  Future<void> deleteAllWaterIntakes() async {
    await _localDataSource.deleteAllWaterIntakes();
  }
}
