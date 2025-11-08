import '../entities/user_settings.dart';

/// Abstract repository interface for user settings
abstract class SettingsRepository {
  /// Get user settings
  Future<UserSettings> getSettings();

  /// Update user settings
  Future<void> updateSettings(UserSettings settings);

  /// Watch settings changes (stream)
  Stream<UserSettings> watchSettings();

  /// Reset settings to default
  Future<void> resetSettings();

  /// Check if settings exist
  Future<bool> hasSettings();

  /// Save initial settings (first-time setup)
  Future<void> saveInitialSettings(UserSettings settings);
}
