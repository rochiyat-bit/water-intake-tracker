import '../../domain/entities/user_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';
import '../models/user_settings_model.dart';

/// Implementation of SettingsRepository using local data source
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource _localDataSource;

  SettingsRepositoryImpl(this._localDataSource);

  @override
  Future<UserSettings> getSettings() async {
    final model = _localDataSource.getSettings();
    return model.toEntity();
  }

  @override
  Future<void> updateSettings(UserSettings settings) async {
    final model = UserSettingsModel.fromEntity(settings);
    await _localDataSource.updateSettings(model);
  }

  @override
  Stream<UserSettings> watchSettings() {
    return _localDataSource
        .watchSettings()
        .map((model) => model.toEntity());
  }

  @override
  Future<void> resetSettings() async {
    await _localDataSource.resetSettings();
  }

  @override
  Future<bool> hasSettings() async {
    return _localDataSource.hasSettings();
  }

  @override
  Future<void> saveInitialSettings(UserSettings settings) async {
    final model = UserSettingsModel.fromEntity(settings);
    await _localDataSource.updateSettings(model);
  }
}
