import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/home/data/models/water_intake_model.dart';
import '../../features/home/data/models/daily_goal_model.dart';
import '../../features/settings/data/models/user_settings_model.dart';
import '../../features/achievements/data/models/achievement_model.dart';

/// Initialize Hive database
class HiveInit {
  static bool _initialized = false;

  /// Initialize Hive and register adapters
  static Future<void> initialize() async {
    if (_initialized) return;

    // Initialize Hive
    await Hive.initFlutter();

    // Register type adapters
    // Note: After running build_runner, these adapters will be generated
    Hive.registerAdapter(WaterIntakeModelAdapter());
    Hive.registerAdapter(DailyGoalModelAdapter());
    Hive.registerAdapter(UserSettingsModelAdapter());
    Hive.registerAdapter(AchievementModelAdapter());

    _initialized = true;
  }

  /// Close all boxes
  static Future<void> closeAll() async {
    await Hive.close();
  }

  /// Delete all data (for testing or reset)
  static Future<void> deleteAll() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    await Hive.deleteBoxFromDisk('water_intakes');
    await Hive.deleteBoxFromDisk('daily_goals');
    await Hive.deleteBoxFromDisk('user_settings');
    await Hive.deleteBoxFromDisk('achievements');
  }
}
