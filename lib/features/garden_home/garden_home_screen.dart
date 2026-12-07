import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/local_storage/garden_state_provider.dart';
import '../../data/models/garden_plant_model.dart';
import 'widgets/cottage_widget.dart';
import 'widgets/draggable_garden_plant.dart';
import 'widgets/garden_background_painter.dart';

/// Screen 1 — الرئيسية (Interactive Garden)
///
/// Full-bleed cozy garden world with the central cottage and freely
/// draggable plants/trees persisted locally (no stats cards or charts).
class GardenHomeScreen extends StatefulWidget {
  const GardenHomeScreen({super.key});

  @override
  State<GardenHomeScreen> createState() => _GardenHomeScreenState();
}

class _GardenHomeScreenState extends State<GardenHomeScreen> {
  static const double _cottageSize = 156;

  bool _isArrangeMode = false;

  void _toggleArrangeMode() {
    setState(() {
      _isArrangeMode = !_isArrangeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final plants = context.watch<GardenStateProvider>().plants;
    // Render plants top-to-bottom by vertical position for natural 2.5D depth.
    final sortedPlants = List<GardenPlantModel>.from(plants)
      ..sort((a, b) => a.dy.compareTo(b.dy));

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final canvasSize = Size(width, height);

        return Stack(
          children: [
            // Full-bleed cozy botanical landscape
            const GardenBackgroundLayer(),

            // Central cute cottage surrounded by open garden ground
            Positioned(
              left: (width * 0.50) - (_cottageSize / 2),
              top: (height * 0.44) - (_cottageSize / 2),
              child: const CottageWidget(size: _cottageSize),
            ),

            // Saved plants & trees at their stored positions, freely movable
            for (final plant in sortedPlants)
              DraggableGardenPlant(
                key: ValueKey('garden_plant_${plant.id}'),
                plant: plant,
                canvasSize: canvasSize,
                isArrangeMode: _isArrangeMode,
                onPositionCommitted: (offset) {
                  context.read<GardenStateProvider>().updatePlantPosition(
                        plant.id,
                        offset.dx,
                        offset.dy,
                      );
                },
              ),

            // Minimal top floating pill banner
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: _GardenTopBanner(
                    isArrangeMode: _isArrangeMode,
                    onToggleArrangeMode: _toggleArrangeMode,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GardenTopBanner extends StatelessWidget {
  const _GardenTopBanner({
    required this.isArrangeMode,
    required this.onToggleArrangeMode,
  });

  final bool isArrangeMode;
  final VoidCallback onToggleArrangeMode;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.softIvory,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: AppColors.softBorder, width: 1.1),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepForest.withValues(alpha: 0.07),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    isArrangeMode
                        ? 'اسحب أي نبتة لتغيير مكانها 🌱'
                        : 'حديقتك.. حرّك نباتاتك كما تحب 🌱',
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppColors.warmCharcoal,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: isArrangeMode
                      ? AppColors.sageGreen
                      : AppColors.softMintTint,
                  borderRadius: BorderRadius.circular(24),
                  child: InkWell(
                    onTap: onToggleArrangeMode,
                    borderRadius: BorderRadius.circular(24),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isArrangeMode
                                ? Icons.check_rounded
                                : Icons.open_with_rounded,
                            size: 16,
                            color: isArrangeMode
                                ? AppColors.softIvory
                                : AppColors.deepForest,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            isArrangeMode ? 'تم' : 'تحريك',
                            style: textTheme.bodyMedium?.copyWith(
                              color: isArrangeMode
                                  ? AppColors.softIvory
                                  : AppColors.deepForest,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
