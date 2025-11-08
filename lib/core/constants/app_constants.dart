/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Water Intake Tracker';
  static const String appVersion = '1.0.0';

  // Default Values
  static const int defaultDailyGoalMl = 2000;
  static const int minDailyGoalMl = 500;
  static const int maxDailyGoalMl = 8000;

  // Water Calculation Constants
  static const int mlPerKgLow = 30;
  static const int mlPerKgHigh = 40;

  // Reminder Settings
  static const int defaultReminderIntervalMinutes = 60;
  static const int minReminderIntervalMinutes = 15;
  static const int maxReminderIntervalMinutes = 480;

  // Undo Time Limit
  static const int undoTimeLimitMinutes = 5;

  // Animation Durations
  static const int shortAnimationMs = 200;
  static const int mediumAnimationMs = 400;
  static const int longAnimationMs = 800;

  // Charts
  static const int defaultChartDays = 7;
  static const int maxChartDays = 90;

  // Pagination
  static const int itemsPerPage = 20;

  // Database Box Names
  static const String waterIntakeBoxName = 'water_intakes';
  static const String dailyGoalBoxName = 'daily_goals';
  static const String settingsBoxName = 'user_settings';
  static const String achievementsBoxName = 'achievements';
  static const String drinkPresetsBoxName = 'drink_presets';

  // Notification IDs
  static const int reminderNotificationId = 1000;
  static const int goalAchievedNotificationId = 2000;
  static const int streakNotificationId = 3000;

  // Notification Channels
  static const String reminderChannelId = 'water_reminders';
  static const String reminderChannelName = 'Water Reminders';
  static const String reminderChannelDescription =
      'Notifications to remind you to drink water';

  static const String achievementChannelId = 'achievements';
  static const String achievementChannelName = 'Achievements';
  static const String achievementChannelDescription =
      'Notifications for unlocked achievements';

  // Unit Conversions
  static const double mlToLiter = 1000.0;
  static const double mlToOz = 29.5735;
  static const double mlToCup = 236.588;

  // Activity Level Multipliers
  static const Map<String, double> activityMultipliers = {
    'sedentary': 1.0,
    'moderate': 1.2,
    'active': 1.4,
    'very_active': 1.6,
  };

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String displayTimeFormat = 'h:mm a';

  // First-time Setup Keys
  static const String isFirstLaunchKey = 'is_first_launch';
  static const String hasCompletedOnboardingKey = 'has_completed_onboarding';

  // Theme
  static const String themeModeKey = 'theme_mode';

  // Streak Grace Period
  static const int streakGracePeriodDays = 1;

  // Achievement Categories
  static const String achievementCategoryStreak = 'streak';
  static const String achievementCategoryGoal = 'goal';
  static const String achievementCategorySpecial = 'special';
  static const String achievementCategoryMilestone = 'milestone';

  // Quick Add Amounts (ml)
  static const List<int> defaultQuickAddAmounts = [
    100,
    200,
    250,
    330,
    500,
    750,
  ];

  // Drink Types
  static const String drinkTypeWater = 'water';
  static const String drinkTypeTea = 'tea';
  static const String drinkTypeCoffee = 'coffee';
  static const String drinkTypeJuice = 'juice';
  static const String drinkTypeMilk = 'milk';
  static const String drinkTypeSports = 'sports';
  static const String drinkTypeCustom = 'custom';
}
