import 'package:flutter_test/flutter_test.dart';
import 'package:study_bloom/core/constants/plant_stages.dart';
import 'package:study_bloom/core/utils/growth_helper.dart';
import 'package:study_bloom/core/utils/time_formatter.dart';

void main() {
  group('GrowthHelper', () {
    test('maps points to expected plant growth stages', () {
      expect(GrowthHelper.stageForPoints(0), PlantGrowthStage.seed);
      expect(GrowthHelper.stageForPoints(19), PlantGrowthStage.seed);
      expect(GrowthHelper.stageForPoints(20), PlantGrowthStage.sprout);
      expect(GrowthHelper.stageForPoints(50), PlantGrowthStage.youngPlant);
      expect(GrowthHelper.stageForPoints(100), PlantGrowthStage.blooming);
    });

    test('clamps normalized garden coordinates inside safe bounds', () {
      final clamped = GrowthHelper.clampGardenPosition(const Offset(-0.5, 1.5));
      expect(clamped.dx, 0.10);
      expect(clamped.dy, 0.80);
    });
  });

  group('TimeFormatter', () {
    test('formats seconds as MM:SS', () {
      expect(TimeFormatter.formatMinutesSeconds(1500), '25:00');
      expect(TimeFormatter.formatMinutesSeconds(65), '01:05');
    });
  });
}
