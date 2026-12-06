import '../../core/constants/encouragement_messages.dart';

/// Stores local onboarding status, total earned points, and active plant ID.
class UserProgressModel {
  const UserProgressModel({
    this.onboardingCompleted = false,
    this.totalPoints = 0,
    this.activePlantId,
    this.lastMood = StudyMood.calm,
  });

  final bool onboardingCompleted;
  final int totalPoints;
  final String? activePlantId;
  final StudyMood lastMood;

  UserProgressModel copyWith({
    bool? onboardingCompleted,
    int? totalPoints,
    String? activePlantId,
    StudyMood? lastMood,
  }) {
    return UserProgressModel(
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      totalPoints: totalPoints ?? this.totalPoints,
      activePlantId: activePlantId ?? this.activePlantId,
      lastMood: lastMood ?? this.lastMood,
    );
  }
}
