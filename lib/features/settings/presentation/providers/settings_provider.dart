import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../../../core/providers/providers.dart';

/// Settings state notifier
class SettingsNotifier extends StateNotifier<AsyncValue<UserSettings>> {
  final SettingsRepository _repository;

  SettingsNotifier(this._repository) : super(const AsyncValue.loading()) {
    _loadSettings();
  }

  /// Load settings
  Future<void> _loadSettings() async {
    try {
      state = const AsyncValue.loading();
      final settings = await _repository.getSettings();
      state = AsyncValue.data(settings);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Update settings
  Future<void> updateSettings(UserSettings settings) async {
    try {
      await _repository.updateSettings(settings);
      state = AsyncValue.data(settings);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Update daily goal
  Future<void> updateDailyGoal(int goalAmount) async {
    state.whenData((settings) async {
      final updated = settings.copyWith(dailyGoal: goalAmount);
      await updateSettings(updated);
    });
  }

  /// Update theme mode
  Future<void> updateThemeMode(String themeMode) async {
    state.whenData((settings) async {
      final updated = settings.copyWith(themeMode: themeMode);
      await updateSettings(updated);
    });
  }

  /// Update reminder enabled
  Future<void> updateReminderEnabled(bool enabled) async {
    state.whenData((settings) async {
      final updated = settings.copyWith(reminderEnabled: enabled);
      await updateSettings(updated);
    });
  }

  /// Update reminder interval
  Future<void> updateReminderInterval(int interval) async {
    state.whenData((settings) async {
      final updated = settings.copyWith(reminderInterval: interval);
      await updateSettings(updated);
    });
  }

  /// Update user profile
  Future<void> updateProfile({
    required double weight,
    required int age,
    required String gender,
    required String activityLevel,
    double? height,
  }) async {
    state.whenData((settings) async {
      final updated = settings.copyWith(
        weight: weight,
        age: age,
        gender: gender,
        activityLevel: activityLevel,
        height: height,
      );
      await updateSettings(updated);
    });
  }

  /// Reset settings
  Future<void> resetSettings() async {
    try {
      await _repository.resetSettings();
      await _loadSettings();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  /// Refresh settings
  Future<void> refresh() async {
    await _loadSettings();
  }
}

/// Settings provider
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<UserSettings>>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return SettingsNotifier(repository);
});

/// Settings stream provider
final settingsStreamProvider = StreamProvider<UserSettings>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return repository.watchSettings();
});

/// Theme mode provider
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settingsAsync = ref.watch(settingsProvider);
  return settingsAsync.when(
    data: (settings) {
      switch (settings.themeMode) {
        case 'light':
          return ThemeMode.light;
        case 'dark':
          return ThemeMode.dark;
        default:
          return ThemeMode.system;
      }
    },
    loading: () => ThemeMode.system,
    error: (_, __) => ThemeMode.system,
  );
});

/// Daily goal provider (convenience)
final dailyGoalProvider = Provider<int>((ref) {
  final settingsAsync = ref.watch(settingsProvider);
  return settingsAsync.when(
    data: (settings) => settings.dailyGoal,
    loading: () => 2000,
    error: (_, __) => 2000,
  );
});

/// Reminder enabled provider (convenience)
final reminderEnabledProvider = Provider<bool>((ref) {
  final settingsAsync = ref.watch(settingsProvider);
  return settingsAsync.when(
    data: (settings) => settings.reminderEnabled,
    loading: () => false,
    error: (_, __) => false,
  );
});
