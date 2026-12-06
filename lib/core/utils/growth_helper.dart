import 'dart:math' as math;
import 'package:flutter/painting.dart';
import '../constants/app_constants.dart';
import '../constants/plant_stages.dart';

/// Pure helpers for plant growth progression, points calculation,
/// and cozy garden placement around the central cottage.
abstract final class GrowthHelper {
  /// Returns the [PlantGrowthStage] for a given [points] total.
  static PlantGrowthStage stageForPoints(int points) {
    return PlantGrowthStage.fromPoints(math.max(0, points));
  }

  /// Returns a `0.0..1.0` progress fraction within the current growth stage.
  static double progressInCurrentStage(int points) {
    final safePoints = math.max(0, points);
    final current = stageForPoints(safePoints);
    final next = current.nextStage;
    if (next == null) return 1.0;

    final span = next.minPoints - current.minPoints;
    if (span <= 0) return 1.0;
    return ((safePoints - current.minPoints) / span).clamp(0.0, 1.0);
  }

  /// Remaining points needed to reach the next stage, or `0` if blooming.
  static int pointsToNextStage(int points) {
    final safePoints = math.max(0, points);
    final next = stageForPoints(safePoints).nextStage;
    if (next == null) return 0;
    return math.max(0, next.minPoints - safePoints);
  }

  /// Points awarded for completing a study session of [minutesCompleted].
  static int pointsForStudySession(int minutesCompleted) {
    if (minutesCompleted <= 0) return 0;
    return math.max(
      AppConstants.minimumSessionBonusPoints,
      minutesCompleted * AppConstants.pointsPerStudyMinute,
    );
  }

  /// Clamps a normalized garden coordinate so plants stay inside the visible
  /// meadow and do not clip off-screen or under the floating nav bar.
  static Offset clampGardenPosition(Offset normalized) {
    return Offset(
      normalized.dx.clamp(0.10, 0.90),
      normalized.dy.clamp(0.14, 0.80),
    );
  }

  /// Predefined cozy spots around the central cottage `(0.5, 0.48)` for
  /// newly unlocked plants so they never spawn directly on top of the house.
  static const List<Offset> _defaultGardenSpots = [
    Offset(0.22, 0.62),
    Offset(0.78, 0.62),
    Offset(0.20, 0.34),
    Offset(0.80, 0.34),
    Offset(0.32, 0.74),
    Offset(0.68, 0.74),
    Offset(0.15, 0.48),
    Offset(0.85, 0.48),
  ];

  /// Picks a clean default normalized `(dx, dy)` spot based on [plantIndex].
  static Offset defaultSpotForIndex(int plantIndex) {
    return _defaultGardenSpots[plantIndex % _defaultGardenSpots.length];
  }
}
