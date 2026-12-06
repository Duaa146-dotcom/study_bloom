import 'plant_stages.dart';

/// Structured asset paths for Study Bloom.
///
/// Custom illustrations placed in `assets/images/` can be wired directly
/// through these paths; until art assets are added, widgets gracefully fall
/// back to vector/painter botanical visuals.
abstract final class AppAssets {
  static const String _houseDir = 'assets/images/house';
  static const String _plantsDir = 'assets/images/plants';
  static const String _gardenDir = 'assets/images/garden';

  // House
  static const String cottageMain = '$_houseDir/cottage_main.png';

  // Garden scenery
  static const String gardenGround = '$_gardenDir/garden_ground.png';
  static const String steppingStone = '$_gardenDir/stepping_stone.png';
  static const String gardenFence = '$_gardenDir/garden_fence.png';

  // Generic stage assets
  static const String stageSeed = '$_plantsDir/stage_seed.png';
  static const String stageSprout = '$_plantsDir/stage_sprout.png';
  static const String stageYoungPlant = '$_plantsDir/stage_young_plant.png';
  static const String stageBlooming = '$_plantsDir/stage_blooming.png';

  /// Returns the expected asset path for a specific [type] and [stage].
  ///
  /// Example: `assets/images/plants/olive_tree_blooming.png`
  static String plantAssetPath(PlantType type, PlantGrowthStage stage) {
    final stageSuffix = switch (stage) {
      PlantGrowthStage.seed => 'seed',
      PlantGrowthStage.sprout => 'sprout',
      PlantGrowthStage.youngPlant => 'young',
      PlantGrowthStage.blooming => 'blooming',
    };
    return '$_plantsDir/${type.key}_$stageSuffix.png';
  }
}
