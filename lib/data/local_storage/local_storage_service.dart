import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/encouragement_messages.dart';
import '../models/garden_plant_model.dart';
import '../models/study_session_model.dart';
import '../models/task_model.dart';
import '../models/user_progress_model.dart';

/// Offline-first local persistence layer backed by Hive boxes.
class LocalStorageService {
  LocalStorageService._();

  static final LocalStorageService instance = LocalStorageService._();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox<Map>(AppConstants.boxTasks),
      Hive.openBox<Map>(AppConstants.boxGardenPlants),
      Hive.openBox<Map>(AppConstants.boxStudySessions),
      Hive.openBox<dynamic>(AppConstants.boxUserProgress),
    ]);
    _initialized = true;
  }

  Box<Map> get _tasksBox => Hive.box<Map>(AppConstants.boxTasks);
  Box<Map> get _plantsBox => Hive.box<Map>(AppConstants.boxGardenPlants);
  Box<Map> get _sessionsBox => Hive.box<Map>(AppConstants.boxStudySessions);
  Box<dynamic> get _progressBox => Hive.box<dynamic>(AppConstants.boxUserProgress);

  // ---------------------------------------------------------------------------
  // Tasks
  // ---------------------------------------------------------------------------

  List<TaskModel> loadTasks() {
    return _tasksBox.values
        .map((raw) => TaskModel.fromMap(raw))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> saveTask(TaskModel task) async {
    await _tasksBox.put(task.id, task.toMap());
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksBox.delete(taskId);
  }

  // ---------------------------------------------------------------------------
  // Garden Plants
  // ---------------------------------------------------------------------------

  List<GardenPlantModel> loadPlants() {
    return _plantsBox.values
        .map((raw) => GardenPlantModel.fromMap(raw))
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> savePlant(GardenPlantModel plant) async {
    await _plantsBox.put(plant.id, plant.toMap());
  }

  Future<void> deletePlant(String plantId) async {
    await _plantsBox.delete(plantId);
  }

  // ---------------------------------------------------------------------------
  // Study Sessions
  // ---------------------------------------------------------------------------

  List<StudySessionModel> loadStudySessions() {
    return _sessionsBox.values
        .map((raw) => StudySessionModel.fromMap(raw))
        .toList()
      ..sort((a, b) => b.completedAt.compareTo(a.completedAt));
  }

  Future<void> saveStudySession(StudySessionModel session) async {
    await _sessionsBox.put(session.id, session.toMap());
  }

  // ---------------------------------------------------------------------------
  // User Progress
  // ---------------------------------------------------------------------------

  UserProgressModel loadUserProgress() {
    final onboardingCompleted = _progressBox.get(
      AppConstants.keyOnboardingCompleted,
      defaultValue: false,
    ) as bool;
    final totalPoints = (_progressBox.get(
      AppConstants.keyTotalPoints,
      defaultValue: 0,
    ) as num)
        .toInt();
    final activePlantId =
        _progressBox.get(AppConstants.keyActivePlantId) as String?;
    final lastMoodKey = _progressBox.get(
      AppConstants.keyLastMoodKey,
      defaultValue: StudyMood.calm.key,
    ) as String;

    return UserProgressModel(
      onboardingCompleted: onboardingCompleted,
      totalPoints: totalPoints,
      activePlantId: activePlantId,
      lastMood: StudyMood.fromKey(lastMoodKey),
    );
  }

  Future<void> saveUserProgress(UserProgressModel progress) async {
    await _progressBox.put(
      AppConstants.keyOnboardingCompleted,
      progress.onboardingCompleted,
    );
    await _progressBox.put(AppConstants.keyTotalPoints, progress.totalPoints);
    await _progressBox.put(AppConstants.keyActivePlantId, progress.activePlantId);
    await _progressBox.put(AppConstants.keyLastMoodKey, progress.lastMood.key);
  }
}
