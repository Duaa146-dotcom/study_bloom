import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_bloom/core/constants/app_colors.dart';
import 'package:study_bloom/core/constants/app_constants.dart';
import 'package:study_bloom/core/constants/plant_stages.dart';
import 'package:study_bloom/shared_widgets/animated_plant_widget.dart';
import 'package:study_bloom/shared_widgets/floating_nav_bar.dart';

void main() {
  group('FloatingNavBar', () {
    testWidgets('renders 3 tabs in RTL order and handles taps', (tester) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: FloatingNavBar(
              currentIndex: 1,
              onTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      final homeFinder = find.text(AppConstants.tabGardenHome);
      final tasksFinder = find.text(AppConstants.tabTasks);
      final timerFinder = find.text(AppConstants.tabTimerMood);

      expect(homeFinder, findsOneWidget);
      expect(tasksFinder, findsOneWidget);
      expect(timerFinder, findsOneWidget);

      // Verify RTL horizontal order: الرئيسية (right) -> مهامي (middle) -> التوقيت (left)
      final homeX = tester.getCenter(homeFinder).dx;
      final tasksX = tester.getCenter(tasksFinder).dx;
      final timerX = tester.getCenter(timerFinder).dx;
      expect(homeX, greaterThan(tasksX));
      expect(tasksX, greaterThan(timerX));

      // Verify active tab underline exists with sageGreen color
      final underlineFinder = find.byWidgetPredicate((widget) {
        if (widget is AnimatedContainer && widget.decoration is BoxDecoration) {
          final box = widget.decoration as BoxDecoration;
          return box.color == AppColors.sageGreen;
        }
        return false;
      });
      expect(underlineFinder, findsNWidgets(3));

      await tester.tap(timerFinder);
      await tester.pumpAndSettle();
      expect(tappedIndex, 2);

      await tester.tap(homeFinder);
      await tester.pumpAndSettle();
      expect(tappedIndex, 0);
    });
  });

  group('AnimatedPlantWidget', () {
    testWidgets('renders fallback cleanly across growth stages and handles tap', (
      tester,
    ) async {
      var tapped = false;

      for (final stage in PlantGrowthStage.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(
                child: AnimatedPlantWidget(
                  plantType: PlantType.oliveTree,
                  growthStage: stage,
                  onTap: () => tapped = true,
                ),
              ),
            ),
          ),
        );

        // Pump a few frames so image errorBuilder and sway animation run cleanly.
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(AnimatedPlantWidget), findsOneWidget);
        expect(find.byType(Icon), findsOneWidget);
      }

      await tester.tap(find.byType(AnimatedPlantWidget));
      await tester.pump(const Duration(milliseconds: 150));
      expect(tapped, isTrue);
    });
  });
}
