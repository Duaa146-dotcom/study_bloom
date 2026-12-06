import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/local_storage/garden_state_provider.dart';
import '../../shared_widgets/animated_plant_widget.dart';

/// Screen 1 — الرئيسية (Interactive Garden)
///
/// Full-bleed cozy garden world with the central cottage and freely
/// draggable plants/trees (no stats cards or charts).
class GardenHomeScreen extends StatelessWidget {
  const GardenHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plants = context.watch<GardenStateProvider>().plants;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Stack(
          children: [
            // Full-bleed cozy meadow background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.warmPaper,
                    AppColors.gardenMeadowLight,
                    AppColors.gardenMeadow,
                  ],
                ),
              ),
            ),
            // Central cozy cottage
            Positioned(
              left: width * 0.5 - 64,
              top: height * 0.44 - 64,
              child: Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: AppColors.softIvory.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: AppColors.softBorder),
                ),
                child: const Icon(
                  Icons.cottage_rounded,
                  size: 68,
                  color: AppColors.softTerracotta,
                ),
              ),
            ),
            // Freely draggable plants/trees
            for (final plant in plants)
              Positioned(
                left: (plant.dx * width) - 38,
                top: (plant.dy * height) - 38,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    final newDx = plant.dx + (details.delta.dx / width);
                    final newDy = plant.dy + (details.delta.dy / height);
                    context
                        .read<GardenStateProvider>()
                        .updatePlantPosition(plant.id, newDx, newDy);
                  },
                  child: AnimatedPlantWidget(
                    plantType: plant.plantType,
                    growthStage: plant.growthStage,
                    size: 76,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
