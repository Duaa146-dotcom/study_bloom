import '../../core/constants/encouragement_messages.dart';

/// Records a completed gentle study session paired with the user's mood.
class StudySessionModel {
  const StudySessionModel({
    required this.id,
    required this.mood,
    required this.plannedMinutes,
    required this.completedMinutes,
    required this.pointsEarned,
    required this.completedAt,
  });

  final String id;
  final StudyMood mood;
  final int plannedMinutes;
  final int completedMinutes;
  final int pointsEarned;
  final DateTime completedAt;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mood': mood.key,
      'plannedMinutes': plannedMinutes,
      'completedMinutes': completedMinutes,
      'pointsEarned': pointsEarned,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  factory StudySessionModel.fromMap(Map<dynamic, dynamic> map) {
    return StudySessionModel(
      id: map['id'] as String,
      mood: StudyMood.fromKey(map['mood'] as String),
      plannedMinutes: (map['plannedMinutes'] as num?)?.toInt() ?? 25,
      completedMinutes: (map['completedMinutes'] as num?)?.toInt() ?? 0,
      pointsEarned: (map['pointsEarned'] as num?)?.toInt() ?? 0,
      completedAt: DateTime.parse(map['completedAt'] as String),
    );
  }
}
