import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/database/hive_init.dart';
import 'core/utils/notification_helper.dart';
import 'app.dart';

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Hive database
  await HiveInit.initialize();

  // Initialize notifications
  final notificationHelper = NotificationHelper();
  await notificationHelper.initialize();
  await notificationHelper.requestPermissions();

  // Run app
  runApp(
    const ProviderScope(
      child: WaterIntakeApp(),
    ),
  );
}
