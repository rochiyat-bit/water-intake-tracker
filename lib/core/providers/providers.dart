import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/home/data/datasources/local_datasource.dart';
import '../../features/home/data/repositories/water_repository_impl.dart';
import '../../features/home/domain/repositories/water_repository.dart';
import '../../features/settings/data/datasources/settings_local_datasource.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/achievements/data/datasources/achievement_local_datasource.dart';
import '../../features/achievements/data/repositories/achievement_repository_impl.dart';
import '../../features/achievements/domain/repositories/achievement_repository.dart';
import '../utils/notification_helper.dart';

// ============================================================================
// DATA SOURCES
// ============================================================================

/// Water local data source provider
final waterLocalDataSourceProvider = Provider<WaterLocalDataSource>((ref) {
  final dataSource = WaterLocalDataSource();
  dataSource.initialize();
  return dataSource;
});

/// Settings local data source provider
final settingsLocalDataSourceProvider =
    Provider<SettingsLocalDataSource>((ref) {
  final dataSource = SettingsLocalDataSource();
  dataSource.initialize();
  return dataSource;
});

/// Achievement local data source provider
final achievementLocalDataSourceProvider =
    Provider<AchievementLocalDataSource>((ref) {
  final dataSource = AchievementLocalDataSource();
  dataSource.initialize();
  return dataSource;
});

// ============================================================================
// REPOSITORIES
// ============================================================================

/// Water repository provider
final waterRepositoryProvider = Provider<WaterRepository>((ref) {
  final localDataSource = ref.watch(waterLocalDataSourceProvider);
  return WaterRepositoryImpl(localDataSource);
});

/// Settings repository provider
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final localDataSource = ref.watch(settingsLocalDataSourceProvider);
  return SettingsRepositoryImpl(localDataSource);
});

/// Achievement repository provider
final achievementRepositoryProvider = Provider<AchievementRepository>((ref) {
  final achievementDataSource = ref.watch(achievementLocalDataSourceProvider);
  final waterDataSource = ref.watch(waterLocalDataSourceProvider);
  return AchievementRepositoryImpl(achievementDataSource, waterDataSource);
});

// ============================================================================
// UTILITIES
// ============================================================================

/// Notification helper provider
final notificationHelperProvider = Provider<NotificationHelper>((ref) {
  final helper = NotificationHelper();
  helper.initialize();
  return helper;
});
