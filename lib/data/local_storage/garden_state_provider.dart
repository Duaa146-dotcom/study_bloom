import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/encouragement_messages.dart';
import '../../core/constants/plant_stages.dart';
import '../../core/utils/growth_helper.dart';
import '../models/garden_plant_model.dart';
import '../models/study_session_model.dart';
import '../models/task_model.dart';
import '../models/user_progress_model.dart';
import 'local_storage_service.dart';

/// Central offline-first state coordinator for Study Bloom.
///
/// Manages tasks, mood/timer sessions, and the interactive garden's
/// plant growth & free-placement positions.
class GardenStateProvider extends ChangeNotifier {
  GardenStateProvider({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService.instance;

  final LocalStorageService _storage;

  List<TaskModel> _tasks = [];
  List<GardenPlantModel> _plants = [];
  List<StudySessionModel> _sessions = [];
  UserProgressModel _progress = const UserProgressModel();
  bool _isLoaded = false;
  int _idCounter = 0;

  bool get isLoaded => _isLoaded;
  List<TaskModel> get tasks => List.unmodifiable(_tasks);
  List<GardenPlantModel> get plants => List.unmodifiable(_plants);
  List<StudySessionModel> get sessions => List.unmodifiable(_sessions);
  UserProgressModel get progress => _progress;

  /// Returns the currently growing plant featured on the Tasks screen.
  GardenPlantModel? get activePlant {
    if (_plants.isEmpty) return null;
    final activeId = _progress.activePlantId;
    if (activeId != null) {
      for (final plant in _plants) {
        if (plant.id == activeId) return plant;
      }
    }
    return _plants.last;
  }

  /// Initializes state from Hive and ensures a starter plant exists.
  Future<void> loadInitialData() async {
    await _storage.init();
    _tasks = _storage.loadTasks();
    _plants = _storage.loadPlants();
    _sessions = _storage.loadStudySessions();
    _progress = _storage.loadUserProgress();

    if (_plants.isEmpty) {
      final starter = _createNewPlant(index: 0);
      _plants = [starter];
      _progress = _progress.copyWith(activePlantId: starter.id);
      await _storage.savePlant(starter);
      await _storage.saveUserProgress(_progress);
    } else if (_progress.activePlantId == null) {
      _progress = _progress.copyWith(activePlantId: _plants.last.id);
      await _storage.saveUserProgress(_progress);
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _progress = _progress.copyWith(onboardingCompleted: true);
    await _storage.saveUserProgress(_progress);
    notifyListeners();
  }

  Future<void> updateMood(StudyMood mood) async {
    _progress = _progress.copyWith(lastMood: mood);
    await _storage.saveUserProgress(_progress);
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Tasks (No subject tags or filters)
  // ---------------------------------------------------------------------------

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final task = TaskModel(
      id: _nextId('task'),
      title: trimmed,
      createdAt: DateTime.now(),
    );
    _tasks.insert(0, task);
    await _storage.saveTask(task);
    notifyListeners();
  }

  Future<void> toggleTaskCompletion(String taskId) async {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return;

    final current = _tasks[index];
    final nowCompleted = !current.isCompleted;
    final updated = current.copyWith(
      isCompleted: nowCompleted,
      completedAt: nowCompleted ? DateTime.now() : null,
    );
    _tasks[index] = updated;
    await _storage.saveTask(updated);

    // Reward points only on completion; never punish or deduct harshly.
    if (nowCompleted && current.completedAt == null) {
      await _awardGrowthPoints(AppConstants.pointsPerCompletedTask);
    } else {
      notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((t) => t.id == taskId);
    await _storage.deleteTask(taskId);
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Study Sessions
  // ---------------------------------------------------------------------------

  Future<int> completeStudySession({
    required StudyMood mood,
    required int plannedMinutes,
    required int completedMinutes,
  }) async {
    final pointsEarned = GrowthHelper.pointsForStudySession(completedMinutes);
    final session = StudySessionModel(
      id: _nextId('session'),
      mood: mood,
      plannedMinutes: plannedMinutes,
      completedMinutes: completedMinutes,
      pointsEarned: pointsEarned,
      completedAt: DateTime.now(),
    );
    _sessions.insert(0, session);
    _progress = _progress.copyWith(lastMood: mood);
    await _storage.saveStudySession(session);
    await _awardGrowthPoints(pointsEarned);
    return pointsEarned;
  }

  // ---------------------------------------------------------------------------
  // Interactive Garden Growth & Free Placement
  // ---------------------------------------------------------------------------

  /// Updates a plant's normalized `(dx, dy)` position after dragging in the garden.
  Future<void> updatePlantPosition(String plantId, double dx, double dy) async {
    final index = _plants.indexWhere((p) => p.id == plantId);
    if (index == -1) return;

    final clamped = GrowthHelper.clampGardenPosition(Offset(dx, dy));
    final updated = _plants[index].copyWith(dx: clamped.dx, dy: clamped.dy);
    _plants[index] = updated;
    await _storage.savePlant(updated);
    notifyListeners();
  }

  /// Adds points to the active growing plant and unlocks a new plant/tree
  /// in the garden once the active one reaches its blooming stage.
  Future<void> _awardGrowthPoints(int points) async {
    if (points <= 0) return;

    var current = activePlant;
    if (current == null) {
      current = _createNewPlant(index: 0);
      _plants.add(current);
      await _storage.savePlant(current);
    }

    final idx = _plants.indexWhere((p) => p.id == current!.id);
    final updatedPlant = current.copyWith(points: current.points + points);
    _plants[idx] = updatedPlant;
    await _storage.savePlant(updatedPlant);

    var nextActiveId = updatedPlant.id;

    // If the active plant just reached blooming, plant a new seed nearby!
    if (updatedPlant.isFullyBloomed) {
      final newPlant = _createNewPlant(index: _plants.length);
      _plants.add(newPlant);
      await _storage.savePlant(newPlant);
      nextActiveId = newPlant.id;
    }

    _progress = _progress.copyWith(
      totalPoints: _progress.totalPoints + points,
      activePlantId: nextActiveId,
    );
    await _storage.saveUserProgress(_progress);
    notifyListeners();
  }

  GardenPlantModel _createNewPlant({required int index}) {
    final species = PlantType.values[index % PlantType.values.length];
    final spot = GrowthHelper.defaultSpotForIndex(index);
    return GardenPlantModel(
      id: _nextId('plant'),
      plantType: species,
      points: 0,
      dx: spot.dx,
      dy: spot.dy,
      createdAt: DateTime.now(),
    );
  }

  String _nextId(String prefix) {
    _idCounter += 1;
    return '${prefix}_${DateTime.now().microsecondsSinceEpoch}_$_idCounter';
  }
}
