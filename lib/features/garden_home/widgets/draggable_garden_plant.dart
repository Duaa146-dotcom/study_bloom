import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/growth_helper.dart';
import '../../../data/models/garden_plant_model.dart';
import '../../../shared_widgets/animated_plant_widget.dart';

/// A single plant/tree placed in the garden that can be freely dragged around
/// and persisted to local storage once released.
class DraggableGardenPlant extends StatefulWidget {
  const DraggableGardenPlant({
    super.key,
    required this.plant,
    required this.canvasSize,
    required this.isArrangeMode,
    required this.onPositionCommitted,
    this.onTap,
  });

  final GardenPlantModel plant;
  final Size canvasSize;
  final bool isArrangeMode;
  final ValueChanged<Offset> onPositionCommitted;
  final VoidCallback? onTap;

  @override
  State<DraggableGardenPlant> createState() => _DraggableGardenPlantState();
}

class _DraggableGardenPlantState extends State<DraggableGardenPlant> {
  static const double _plantSize = 78;

  Offset? _dragOffset;
  bool _isDragging = false;

  Offset get _effectiveNormalized =>
      _dragOffset ?? Offset(widget.plant.dx, widget.plant.dy);

  @override
  void didUpdateWidget(covariant DraggableGardenPlant oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isDragging &&
        (oldWidget.plant.dx != widget.plant.dx ||
            oldWidget.plant.dy != widget.plant.dy)) {
      _dragOffset = null;
    }
  }

  void _handlePanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
      _dragOffset = Offset(widget.plant.dx, widget.plant.dy);
    });
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    final width = widget.canvasSize.width;
    final height = widget.canvasSize.height;
    if (width <= 0 || height <= 0) return;

    final current = _effectiveNormalized;
    final next = GrowthHelper.clampGardenPosition(
      Offset(
        current.dx + (details.delta.dx / width),
        current.dy + (details.delta.dy / height),
      ),
    );
    setState(() {
      _dragOffset = next;
    });
  }

  void _handlePanEnd([DragEndDetails? details]) {
    final committed = _dragOffset;
    setState(() {
      _isDragging = false;
    });
    if (committed != null) {
      widget.onPositionCommitted(committed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pos = _effectiveNormalized;
    final left = (pos.dx * widget.canvasSize.width) - (_plantSize / 2);
    final top = (pos.dy * widget.canvasSize.height) - (_plantSize / 2);

    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onPanStart: _handlePanStart,
        onPanUpdate: _handlePanUpdate,
        onPanEnd: _handlePanEnd,
        onPanCancel: _handlePanEnd,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _isDragging ? 1.12 : 1.0,
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          child: SizedBox(
            width: _plantSize,
            height: _plantSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (widget.isArrangeMode || _isDragging)
                  Positioned(
                    bottom: 2,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: _isDragging ? 54 : 46,
                      height: _isDragging ? 16 : 13,
                      decoration: BoxDecoration(
                        color: (_isDragging
                                ? AppColors.sageGreen
                                : AppColors.softMintTint)
                            .withValues(alpha: _isDragging ? 0.35 : 0.85),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.sageGreen.withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                AnimatedPlantWidget(
                  plantType: widget.plant.plantType,
                  growthStage: widget.plant.growthStage,
                  size: _plantSize,
                  onTap: widget.onTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
