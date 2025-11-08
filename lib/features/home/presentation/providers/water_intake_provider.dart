import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/water_intake.dart';
import '../../domain/entities/daily_goal.dart';
import '../../domain/repositories/water_repository.dart';
import '../../../../core/providers/providers.dart';
import '../../../../core/utils/date_utils.dart' as date_utils;
import '../../../../core/constants/drink_presets.dart';

/// Water intake state
class WaterIntakeState {
  final List<WaterIntake> todayIntakes;
  final DailyGoal? todayGoal;
  final bool isLoading;
  final String? error;

  const WaterIntakeState({
    this.todayIntakes = const [],
    this.todayGoal,
    this.isLoading = false,
    this.error,
  });

  WaterIntakeState copyWith({
    List<WaterIntake>? todayIntakes,
    DailyGoal? todayGoal,
    bool? isLoading,
    String? error,
  }) {
    return WaterIntakeState(
      todayIntakes: todayIntakes ?? this.todayIntakes,
      todayGoal: todayGoal ?? this.todayGoal,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  /// Get total intake for today
  int get totalIntakeToday {
    return todayIntakes.fold<int>(
      0,
      (sum, intake) => sum + intake.amount,
    );
  }

  /// Get progress percentage
  double get progressPercentage {
    if (todayGoal == null || todayGoal!.goalAmount == 0) return 0.0;
    return (totalIntakeToday / todayGoal!.goalAmount * 100).clamp(0.0, 150.0);
  }

  /// Check if goal is achieved
  bool get isGoalAchieved {
    if (todayGoal == null) return false;
    return totalIntakeToday >= todayGoal!.goalAmount;
  }

  /// Get remaining amount to reach goal
  int get remainingAmount {
    if (todayGoal == null) return 0;
    final remaining = todayGoal!.goalAmount - totalIntakeToday;
    return remaining > 0 ? remaining : 0;
  }
}

/// Water intake state notifier
class WaterIntakeNotifier extends StateNotifier<WaterIntakeState> {
  final WaterRepository _repository;
  final Ref _ref;

  WaterIntakeNotifier(this._repository, this._ref)
      : super(const WaterIntakeState()) {
    _loadTodayData();
  }

  /// Load today's data
  Future<void> _loadTodayData() async {
    try {
      state = state.copyWith(isLoading: true);

      final today = date_utils.DateUtils.today;
      final intakes = await _repository.getWaterIntakesForDate(today);
      final goal = await _repository.getDailyGoalForDate(today);

      // If no goal exists for today, create one with default settings
      DailyGoal todayGoal;
      if (goal == null) {
        final settings = await _ref.read(settingsRepositoryProvider).getSettings();
        todayGoal = DailyGoal(
          id: const Uuid().v4(),
          date: today,
          goalAmount: settings.dailyGoal,
          actualAmount: 0,
          achievementPercentage: 0.0,
          isAchieved: false,
          drinkCount: 0,
          updatedAt: DateTime.now(),
        );
        await _repository.updateDailyGoal(todayGoal);
      } else {
        todayGoal = goal;
      }

      state = state.copyWith(
        todayIntakes: intakes,
        todayGoal: todayGoal,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  /// Add water intake
  Future<void> addWaterIntake({
    required int amount,
    String drinkType = 'water',
    String? note,
  }) async {
    try {
      final now = DateTime.now();
      final today = date_utils.DateUtils.today;

      // Get drink preset info
      final preset = DrinkPresets.getById(drinkType);

      final intake = WaterIntake(
        id: const Uuid().v4(),
        date: today,
        amount: amount,
        drinkType: drinkType,
        drinkTypeColor: '#${preset.color.value.toRadixString(16).substring(2)}',
        drinkTypeIcon: preset.icon,
        note: note,
        timestamp: now,
        createdAt: now,
        updatedAt: now,
      );

      await _repository.addWaterIntake(intake);

      // Update today's goal
      await _updateTodayGoal();

      // Reload data
      await _loadTodayData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Update water intake
  Future<void> updateWaterIntake(WaterIntake intake) async {
    try {
      final updated = intake.copyWith(
        updatedAt: DateTime.now(),
      );

      await _repository.updateWaterIntake(updated);
      await _updateTodayGoal();
      await _loadTodayData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Delete water intake
  Future<void> deleteWaterIntake(String id) async {
    try {
      await _repository.deleteWaterIntake(id);
      await _updateTodayGoal();
      await _loadTodayData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Update today's goal with current intake
  Future<void> _updateTodayGoal() async {
    final today = date_utils.DateUtils.today;
    final totalAmount = await _repository.getTotalIntakeForDate(today);
    final drinkCount = await _repository.getDrinkCountForDate(today);

    if (state.todayGoal != null) {
      final percentage =
          (totalAmount / state.todayGoal!.goalAmount * 100).clamp(0.0, 200.0);

      final updatedGoal = state.todayGoal!.copyWith(
        actualAmount: totalAmount,
        achievementPercentage: percentage,
        isAchieved: totalAmount >= state.todayGoal!.goalAmount,
        drinkCount: drinkCount,
        updatedAt: DateTime.now(),
      );

      await _repository.updateDailyGoal(updatedGoal);
    }
  }

  /// Set daily goal amount
  Future<void> setDailyGoal(int goalAmount) async {
    try {
      if (state.todayGoal != null) {
        final updatedGoal = state.todayGoal!.copyWith(
          goalAmount: goalAmount,
          achievementPercentage: (state.todayGoal!.actualAmount / goalAmount * 100)
              .clamp(0.0, 200.0),
          isAchieved: state.todayGoal!.actualAmount >= goalAmount,
          updatedAt: DateTime.now(),
        );

        await _repository.updateDailyGoal(updatedGoal);
        await _loadTodayData();
      }
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Refresh data
  Future<void> refresh() async {
    await _loadTodayData();
  }
}

/// Water intake provider
final waterIntakeProvider =
    StateNotifierProvider<WaterIntakeNotifier, WaterIntakeState>((ref) {
  final repository = ref.watch(waterRepositoryProvider);
  return WaterIntakeNotifier(repository, ref);
});

/// Today's water intakes stream provider
final todayWaterIntakesStreamProvider =
    StreamProvider<List<WaterIntake>>((ref) {
  final repository = ref.watch(waterRepositoryProvider);
  return repository.watchWaterIntakesForDate(date_utils.DateUtils.today);
});
