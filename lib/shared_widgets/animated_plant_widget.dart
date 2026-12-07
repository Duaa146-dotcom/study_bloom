import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/plant_stages.dart';

/// Reusable plant/tree widget with gentle breathing/sway and tap bounce.
///
/// Uses [AppAssets.plantAssetPath] when an image asset is present and falls back
/// gracefully to a custom botanical illustration so every stage renders cleanly.
class AnimatedPlantWidget extends StatefulWidget {
  const AnimatedPlantWidget({
    super.key,
    required this.plantType,
    required this.growthStage,
    this.size = 76,
    this.onTap,
  });

  final PlantType plantType;
  final PlantGrowthStage growthStage;
  final double size;
  final VoidCallback? onTap;

  @override
  State<AnimatedPlantWidget> createState() => _AnimatedPlantWidgetState();
}

class _AnimatedPlantWidgetState extends State<AnimatedPlantWidget>
    with TickerProviderStateMixin {
  late final AnimationController _swayController;
  late final AnimationController _tapController;
  late final Animation<double> _tapScale;

  @override
  void initState() {
    super.initState();
    _swayController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    _tapScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.14), weight: 45),
      TweenSequenceItem(tween: Tween(begin: 1.14, end: 1.0), weight: 55),
    ]).animate(
      CurvedAnimation(parent: _tapController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _swayController.dispose();
    _tapController.dispose();
    super.dispose();
  }

  void _handleTap() {
    _tapController.forward(from: 0);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final assetPath = AppAssets.plantAssetPath(
      widget.plantType,
      widget.growthStage,
    );

    return Semantics(
      label: '${widget.plantType.arabicName} - ${widget.growthStage.arabicLabel}',
      button: widget.onTap != null,
      child: GestureDetector(
        onTap: _handleTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedBuilder(
          animation: Listenable.merge([_swayController, _tapController]),
          builder: (context, child) {
            final breath = 1.0 + (0.03 * math.sin(_swayController.value * math.pi));
            final swayAngle =
                0.035 * math.sin((_swayController.value - 0.5) * math.pi);

            return Transform.scale(
              scale: breath * _tapScale.value,
              child: Transform.rotate(
                angle: swayAngle,
                alignment: Alignment.bottomCenter,
                child: child,
              ),
            );
          },
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Image.asset(
              assetPath,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => _BotanicalFallbackIllustration(
                plantType: widget.plantType,
                growthStage: widget.growthStage,
                size: widget.size,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BotanicalFallbackIllustration extends StatelessWidget {
  const _BotanicalFallbackIllustration({
    required this.plantType,
    required this.growthStage,
    required this.size,
  });

  final PlantType plantType;
  final PlantGrowthStage growthStage;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color tint, double iconScale) = switch (growthStage) {
      PlantGrowthStage.seed => (Icons.spa_outlined, AppColors.softTerracotta, 0.52),
      PlantGrowthStage.sprout => (Icons.eco_outlined, AppColors.sageGreen, 0.62),
      PlantGrowthStage.youngPlant => (Icons.local_florist_outlined, AppColors.sageGreen, 0.72),
      PlantGrowthStage.blooming => (
          plantType.isTree ? Icons.park_rounded : Icons.local_florist_rounded,
          AppColors.deepForest,
          0.84,
        ),
    };

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          width: size * 0.56,
          height: size * 0.14,
          decoration: BoxDecoration(
            color: AppColors.deepForest.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(size),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: size * 0.06),
          child: Icon(
            icon,
            size: size * iconScale,
            color: tint,
          ),
        ),
      ],
    );
  }
}
