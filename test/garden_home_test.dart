import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:study_bloom/core/constants/plant_stages.dart';
import 'package:study_bloom/data/local_storage/garden_state_provider.dart';
import 'package:study_bloom/data/local_storage/local_storage_service.dart';
import 'package:study_bloom/data/models/garden_plant_model.dart';
import 'package:study_bloom/data/models/study_session_model.dart';
import 'package:study_bloom/data/models/task_model.dart';
import 'package:study_bloom/data/models/user_progress_model.dart';
import 'package:study_bloom/features/garden_home/garden_home_screen.dart';
import 'package:study_bloom/features/garden_home/widgets/cottage_widget.dart';
import 'package:study_bloom/features/garden_home/widgets/draggable_garden_plant.dart';
import 'package:study_bloom/features/garden_home/widgets/garden_background_painter.dart';

class _FakeGardenStorage implements LocalStorageService {
  _FakeGardenStorage({List<GardenPlantModel>? initialPlants})
      : plants = initialPlants ?? [];

  final List<GardenPlantModel> plants;
  UserProgressModel progress = const UserProgressModel(onboardingCompleted: true);

  @override
  Future<void> init() async {}

  @override
  List<TaskModel> loadTasks() => [];

  @override
  Future<void> saveTask(TaskModel task) async {}

  @override
  Future<void> deleteTask(String id) async {}

  @override
  List<GardenPlantModel> loadPlants() => List.of(plants);

  @override
  Future<void> savePlant(GardenPlantModel plant) async {
    final idx = plants.indexWhere((p) => p.id == plant.id);
    if (idx == -1) {
      plants.add(plant);
    } else {
      plants[idx] = plant;
    }
  }

  @override
  Future<void> deletePlant(String plantId) async {
    plants.removeWhere((p) => p.id == plantId);
  }

  @override
  List<StudySessionModel> loadStudySessions() => [];

  @override
  Future<void> saveStudySession(StudySessionModel session) async {}

  @override
  UserProgressModel loadUserProgress() => progress;

  @override
  Future<void> saveUserProgress(UserProgressModel updated) async {
    progress = updated;
  }
}

void main() {
  testWidgets(
    'GardenHomeScreen renders cottage, saved plants, and persists drag updates',
    (tester) async {
      final storage = _FakeGardenStorage(
        initialPlants: [
          GardenPlantModel(
            id: 'plant_1',
            plantType: PlantType.oliveTree,
            points: 120,
            dx: 0.25,
            dy: 0.60,
            createdAt: DateTime(2026, 1, 1),
          ),
          GardenPlantModel(
            id: 'plant_2',
            plantType: PlantType.jasmine,
            points: 30,
            dx: 0.75,
            dy: 0.62,
            createdAt: DateTime(2026, 1, 2),
          ),
        ],
      );
      final provider = GardenStateProvider(storage: storage);
      await provider.loadInitialData();

      await tester.pumpWidget(
        ChangeNotifierProvider<GardenStateProvider>.value(
          value: provider,
          child: const MaterialApp(
            home: Scaffold(
              body: GardenHomeScreen(),
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 100));

      // Verify full-bleed background, central cottage, banner, and all saved plants
      expect(find.byType(GardenBackgroundLayer), findsOneWidget);
      expect(find.byType(CottageWidget), findsOneWidget);
      expect(find.byType(DraggableGardenPlant), findsNWidgets(2));
      expect(find.text('حديقتك.. حرّك نباتاتك كما تحب 🌱'), findsOneWidget);
      expect(find.text('تحريك'), findsOneWidget);

      // Toggle arrange mode via the top pill button
      await tester.tap(find.text('تحريك'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('تم'), findsOneWidget);
      expect(find.text('اسحب أي نبتة لتغيير مكانها 🌱'), findsOneWidget);

      // Drag the first plant and verify its updated position is saved locally
      final initialDx = provider.plants.first.dx;
      final initialDy = provider.plants.first.dy;

      final firstPlantFinder = find.byKey(const ValueKey('garden_plant_plant_1'));
      await tester.drag(firstPlantFinder, const Offset(120, -60));
      await tester.pump(const Duration(milliseconds: 200));

      final updatedPlant = provider.plants.firstWhere((p) => p.id == 'plant_1');
      expect(updatedPlant.dx, greaterThan(initialDx));
      expect(updatedPlant.dy, lessThan(initialDy));
      expect(storage.plants.firstWhere((p) => p.id == 'plant_1').dx, updatedPlant.dx);
      expect(storage.plants.firstWhere((p) => p.id == 'plant_1').dy, updatedPlant.dy);
    },
  );
}
