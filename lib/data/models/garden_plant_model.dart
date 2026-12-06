import 'package:flutter/painting.dart';
import '../../core/constants/plant_stages.dart';
import '../../core/utils/growth_helper.dart';

/// Represents a plant or tree placed in the user's interactive garden.
///
/// Coordinates [dx] and [dy] are normalized (`0.0` to `1.0`) relative to the
/// garden canvas so layouts adapt cleanly across different screen sizes.
class GardenPlantModel {
  const GardenPlantModel({
    required this.id,
    required this.plantType,
    required this.points,
    required this.dx,
    required this.dy,
    required this.createdAt,
  });

  final String id;
  final PlantType plantType;
  final int points;
  final double dx;
  final double dy;
  final DateTime createdAt;

  /// Current growth stage derived from [points].
  PlantGrowthStage get growthStage => GrowthHelper.stageForPoints(points);

  /// Normalized position as a Flutter [Offset].
  Offset get position => Offset(dx, dy);

  /// Progress fraction (`0.0..1.0`) toward the next growth stage.
  double get stageProgress => GrowthHelper.progressInCurrentStage(points);

  /// Whether this plant has reached its final blooming stage.
  bool get isFullyBloomed => growthStage == PlantGrowthStage.blooming;

  GardenPlantModel copyWith({
    String? id,
    PlantType? plantType,
    int? points,
    double? dx,
    double? dy,
    DateTime? createdAt,
  }) {
    return GardenPlantModel(
      id: id ?? this.id,
      plantType: plantType ?? this.plantType,
      points: points ?? this.points,
      dx: dx ?? this.dx,
      dy: dy ?? this.dy,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plantType': plantType.key,
      'points': points,
      'growthStage': growthStage.stageIndex,
      'dx': dx,
      'dy': dy,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GardenPlantModel.fromMap(Map<dynamic, dynamic> map) {
    return GardenPlantModel(
      id: map['id'] as String,
      plantType: PlantType.fromKey(map['plantType'] as String),
      points: (map['points'] as num?)?.toInt() ?? 0,
      dx: (map['dx'] as num?)?.toDouble() ?? 0.25,
      dy: (map['dy'] as num?)?.toDouble() ?? 0.60,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
