/// Growth stages for every plant and tree in Study Bloom.
enum PlantGrowthStage {
  /// Stage 0: Seed (بذرة)
  seed(
    stageIndex: 0,
    minPoints: 0,
    arabicLabel: 'بذرة صغيرة',
    shortHint: 'بداية هادئة ومليئة بالأمل',
  ),

  /// Stage 1: Sprout (برعم)
  sprout(
    stageIndex: 1,
    minPoints: 20,
    arabicLabel: 'برعم أخضر',
    shortHint: 'أوراقك الأولى بدأت بالظهور',
  ),

  /// Stage 2: Young Plant (نبتة يافعة)
  youngPlant(
    stageIndex: 2,
    minPoints: 50,
    arabicLabel: 'نبتة يافعة',
    shortHint: 'تنمو بثبات مع كل خطوة',
  ),

  /// Stage 3: Leafy / Blooming Plant or Mini Tree (شجرة مزهرة)
  blooming(
    stageIndex: 3,
    minPoints: 100,
    arabicLabel: 'مزهرة ومورقة',
    shortHint: 'ازدهرت بفضل اجتهادك اللطيف',
  );

  const PlantGrowthStage({
    required this.stageIndex,
    required this.minPoints,
    required this.arabicLabel,
    required this.shortHint,
  });

  final int stageIndex;
  final int minPoints;
  final String arabicLabel;
  final String shortHint;

  /// Returns the growth stage corresponding to [points].
  static PlantGrowthStage fromPoints(int points) {
    if (points >= PlantGrowthStage.blooming.minPoints) {
      return PlantGrowthStage.blooming;
    }
    if (points >= PlantGrowthStage.youngPlant.minPoints) {
      return PlantGrowthStage.youngPlant;
    }
    if (points >= PlantGrowthStage.sprout.minPoints) {
      return PlantGrowthStage.sprout;
    }
    return PlantGrowthStage.seed;
  }

  /// Returns the next stage, or `null` if already at [blooming].
  PlantGrowthStage? get nextStage {
    return switch (this) {
      PlantGrowthStage.seed => PlantGrowthStage.sprout,
      PlantGrowthStage.sprout => PlantGrowthStage.youngPlant,
      PlantGrowthStage.youngPlant => PlantGrowthStage.blooming,
      PlantGrowthStage.blooming => null,
    };
  }
}

/// Supported botanical plant and tree species in the garden.
enum PlantType {
  oliveTree(
    key: 'olive_tree',
    arabicName: 'شجرة زيتون',
    isTree: true,
  ),
  jasmine(
    key: 'jasmine',
    arabicName: 'ياسمين دمشقي',
    isTree: false,
  ),
  lavender(
    key: 'lavender',
    arabicName: 'خزامى هادئة',
    isTree: false,
  ),
  lemonTree(
    key: 'lemon_tree',
    arabicName: 'شجرة ليمون',
    isTree: true,
  ),
  mint(
    key: 'mint',
    arabicName: 'نعناع بري',
    isTree: false,
  );

  const PlantType({
    required this.key,
    required this.arabicName,
    required this.isTree,
  });

  final String key;
  final String arabicName;
  final bool isTree;

  static PlantType fromKey(String key) {
    return PlantType.values.firstWhere(
      (type) => type.key == key,
      orElse: () => PlantType.oliveTree,
    );
  }
}
