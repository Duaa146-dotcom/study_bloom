import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:study_bloom/data/local_storage/garden_state_provider.dart';
import 'package:study_bloom/data/local_storage/local_storage_service.dart';
import 'package:study_bloom/data/models/garden_plant_model.dart';
import 'package:study_bloom/data/models/study_session_model.dart';
import 'package:study_bloom/data/models/task_model.dart';
import 'package:study_bloom/data/models/user_progress_model.dart';
import 'package:study_bloom/features/main_shell/main_shell_screen.dart';
import 'package:study_bloom/features/splash_onboarding/onboarding_screen.dart';
import 'package:study_bloom/features/splash_onboarding/splash_screen.dart';

class _FakeLocalStorageService implements LocalStorageService {
  _FakeLocalStorageService({UserProgressModel? initialProgress})
      : progress = initialProgress ?? const UserProgressModel();

  UserProgressModel progress;
  final List<GardenPlantModel> plants = [];
  final List<TaskModel> tasks = [];
  final List<StudySessionModel> sessions = [];

  @override
  Future<void> init() async {}

  @override
  List<TaskModel> loadTasks() => List.of(tasks);

  @override
  Future<void> saveTask(TaskModel task) async {}

  @override
  Future<void> deleteTask(String id) async {}

  @override
  List<GardenPlantModel> loadPlants() => List.of(plants);

  @override
  Future<void> savePlant(GardenPlantModel plant) async {
    plants.add(plant);
  }

  @override
  List<StudySessionModel> loadStudySessions() => List.of(sessions);

  @override
  Future<void> saveStudySession(StudySessionModel session) async {
    sessions.add(session);
  }

  @override
  UserProgressModel loadUserProgress() => progress;

  @override
  Future<void> saveUserProgress(UserProgressModel updated) async {
    progress = updated;
  }
}

Widget _wrapWithProvider(GardenStateProvider provider, Widget child) {
  return ChangeNotifierProvider<GardenStateProvider>.value(
    value: provider,
    child: MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: child,
      ),
    ),
  );
}

void main() {
  testWidgets(
    'SplashScreen transitions to OnboardingScreen on first launch',
    (tester) async {
      final storage = _FakeLocalStorageService(
        initialProgress: const UserProgressModel(onboardingCompleted: false),
      );
      final provider = GardenStateProvider(storage: storage);

      await tester.pumpWidget(
        _wrapWithProvider(
          provider,
          const SplashScreen(minimumDuration: Duration(milliseconds: 50)),
        ),
      );

      expect(find.text('Study Bloom'), findsOneWidget);
      expect(find.text('ازرع إنجازاتك'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('أهلًا بك في حديقتك الصغيرة'), findsOneWidget);
      expect(find.text('ابدأ حديقتك'), findsOneWidget);
      expect(find.text('تخطي'), findsOneWidget);
    },
  );

  testWidgets(
    'SplashScreen transitions directly to MainShellScreen when onboarding is completed',
    (tester) async {
      final storage = _FakeLocalStorageService(
        initialProgress: const UserProgressModel(onboardingCompleted: true),
      );
      final provider = GardenStateProvider(storage: storage);

      await tester.pumpWidget(
        _wrapWithProvider(
          provider,
          const SplashScreen(minimumDuration: Duration(milliseconds: 50)),
        ),
      );

      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(MainShellScreen), findsOneWidget);
    },
  );

  testWidgets(
    'OnboardingScreen primary CTA saves onboarding flag and opens MainShellScreen',
    (tester) async {
      final storage = _FakeLocalStorageService(
        initialProgress: const UserProgressModel(onboardingCompleted: false),
      );
      final provider = GardenStateProvider(storage: storage);
      await provider.loadInitialData();

      await tester.pumpWidget(
        _wrapWithProvider(provider, const OnboardingScreen()),
      );

      await tester.tap(find.text('ابدأ حديقتك'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(provider.progress.onboardingCompleted, isTrue);
      expect(storage.progress.onboardingCompleted, isTrue);
      expect(find.byType(MainShellScreen), findsOneWidget);
    },
  );

  testWidgets(
    'OnboardingScreen skip button saves onboarding flag and opens MainShellScreen',
    (tester) async {
      final storage = _FakeLocalStorageService(
        initialProgress: const UserProgressModel(onboardingCompleted: false),
      );
      final provider = GardenStateProvider(storage: storage);
      await provider.loadInitialData();

      await tester.pumpWidget(
        _wrapWithProvider(provider, const OnboardingScreen()),
      );

      await tester.tap(find.text('تخطي'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(provider.progress.onboardingCompleted, isTrue);
      expect(storage.progress.onboardingCompleted, isTrue);
      expect(find.byType(MainShellScreen), findsOneWidget);
    },
  );
}
