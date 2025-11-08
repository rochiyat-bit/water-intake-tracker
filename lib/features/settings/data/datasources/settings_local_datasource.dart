import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_settings_model.dart';
import '../../../../core/constants/app_constants.dart';

/// Local data source for user settings using Hive
class SettingsLocalDataSource {
  late Box<UserSettingsModel> _settingsBox;
  static const String _settingsKey = 'user_settings';

  /// Initialize data source
  Future<void> initialize() async {
    _settingsBox = await Hive.openBox<UserSettingsModel>(
      AppConstants.settingsBoxName,
    );
  }

  /// Get user settings
  UserSettingsModel getSettings() {
    return _settingsBox.get(_settingsKey) ?? UserSettingsModel.defaultSettings();
  }

  /// Update user settings
  Future<void> updateSettings(UserSettingsModel settings) async {
    await _settingsBox.put(_settingsKey, settings);
  }

  /// Watch settings changes
  Stream<UserSettingsModel> watchSettings() {
    return _settingsBox.watch(key: _settingsKey).map(
          (_) => getSettings(),
        );
  }

  /// Check if settings exist
  bool hasSettings() {
    return _settingsBox.containsKey(_settingsKey);
  }

  /// Reset settings to default
  Future<void> resetSettings() async {
    await _settingsBox.put(_settingsKey, UserSettingsModel.defaultSettings());
  }

  /// Close box
  Future<void> close() async {
    await _settingsBox.close();
  }
}
