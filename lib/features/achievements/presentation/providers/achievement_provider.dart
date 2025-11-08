import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/achievement.dart';
import '../../domain/repositories/achievement_repository.dart';
import '../../../../core/providers/providers.dart';

/// Achievement state notifier
class AchievementNotifier extends StateNotifier<AsyncValue<List<Achievement>>> {
  final AchievementRepository _repository;

  AchievementNotifier(this._repository) : super(const AsyncValue.loading()) {
    _loadAchievements();
  }

  /// Load achievements
  Future<void> _loadAchievements() async {
    try {
      state = const AsyncValue.loading();
      final achievements = await _repository.getAllAchievements();
      state = AsyncValue.data(achievements);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Unlock achievement
  Future<void> unlockAchievement(String id) async {
    try {
      await _repository.unlockAchievement(id);
      await _loadAchievements();
    } catch (e) {
      // Handle error
    }
  }

  /// Update achievement progress
  Future<void> updateProgress(String id, int progress) async {
    try {
      await _repository.updateAchievementProgress(id, progress);
      await _loadAchievements();
    } catch (e) {
      // Handle error
    }
  }

  /// Refresh achievements
  Future<void> refresh() async {
    await _loadAchievements();
  }
}

/// Achievement provider
final achievementProvider =
    StateNotifierProvider<AchievementNotifier, AsyncValue<List<Achievement>>>(
        (ref) {
  final repository = ref.watch(achievementRepositoryProvider);
  return AchievementNotifier(repository);
});

/// Unlocked achievements provider
final unlockedAchievementsProvider =
    FutureProvider<List<Achievement>>((ref) async {
  final repository = ref.watch(achievementRepositoryProvider);
  return repository.getUnlockedAchievements();
});

/// Locked achievements provider
final lockedAchievementsProvider = FutureProvider<List<Achievement>>((ref) async {
  final repository = ref.watch(achievementRepositoryProvider);
  return repository.getLockedAchievements();
});

/// Current streak provider
final currentStreakProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(achievementRepositoryProvider);
  return repository.getCurrentStreak();
});

/// Longest streak provider
final longestStreakProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(achievementRepositoryProvider);
  return repository.getLongestStreak();
});

/// Total water consumed provider
final totalWaterConsumedProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(achievementRepositoryProvider);
  return repository.getTotalWaterConsumed();
});

/// Achievement count provider
final achievementCountProvider = Provider<Map<String, int>>((ref) {
  final achievementsAsync = ref.watch(achievementProvider);
  return achievementsAsync.when(
    data: (achievements) {
      final unlocked =
          achievements.where((a) => a.isUnlocked).length;
      final total = achievements.length;
      return {'unlocked': unlocked, 'total': total};
    },
    loading: () => {'unlocked': 0, 'total': 0},
    error: (_, __) => {'unlocked': 0, 'total': 0},
  );
});
