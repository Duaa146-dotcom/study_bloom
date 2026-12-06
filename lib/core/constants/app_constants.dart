/// Application-wide constants, route keys, Hive box names, and point rules.
abstract final class AppConstants {
  static const String appName = 'Study Bloom';
  static const String appNameArabic = 'حديقة الدراسة';

  // Bottom navigation tab labels (strictly 3 tabs, RTL order)
  static const String tabGardenHome = 'الرئيسية';
  static const String tabTasks = 'مهامي';
  static const String tabTimerMood = 'التوقيت';

  // Routes
  static const String routeSplash = '/';
  static const String routeOnboarding = '/onboarding';
  static const String routeMainShell = '/main';

  // Hive Box Names
  static const String boxTasks = 'tasks_box';
  static const String boxGardenPlants = 'garden_plants_box';
  static const String boxStudySessions = 'study_sessions_box';
  static const String boxUserProgress = 'user_progress_box';

  // Storage keys inside boxUserProgress
  static const String keyOnboardingCompleted = 'onboarding_completed';
  static const String keyTotalPoints = 'total_points';
  static const String keyActivePlantId = 'active_plant_id';
  static const String keyLastMoodKey = 'last_mood_key';

  // Points & Growth rules
  static const int pointsPerCompletedTask = 15;
  static const int pointsPerStudyMinute = 1;
  static const int minimumSessionBonusPoints = 5;
  static const int pointsToUnlockNextPlant = 100;
}
