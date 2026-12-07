import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Friendly potted plant mascot for Study Bloom.
///
/// Renders a terracotta pot with a gentle smile and layered botanical leaves
/// in Sage Green and Deep Forest, with an optional subtle breathing sway.
class PlantMascot extends StatefulWidget {
  const PlantMascot({
    super.key,
    this.size = 132,
    this.animate = true,
  });

  final double size;
  final bool animate;

  @override
  State<PlantMascot> createState() => _PlantMascotState();
}

class _PlantMascotState extends State<PlantMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant PlantMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate != oldWidget.animate) {
      if (widget.animate) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final sway = widget.animate
            ? math.sin(_controller.value * math.pi * 2) * 0.025
            : 0.0;
        final breath = widget.animate
            ? 1.0 + math.sin(_controller.value * math.pi * 2) * 0.015
            : 1.0;

        return Transform.scale(
          scale: breath,
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: _PlantMascotPainter(leafSway: sway),
            ),
          ),
        );
      },
    );
  }
}

class _PlantMascotPainter extends CustomPainter {
  const _PlantMascotPainter({required this.leafSway});

  final double leafSway;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground shadow oval under the pot
    final shadowPaint = Paint()
      ..color = AppColors.sageGreen.withValues(alpha: 0.18);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.91),
        width: w * 0.54,
        height: h * 0.08,
      ),
      shadowPaint,
    );

    // Stem + Leaves (swaying gently from the soil line)
    canvas.save();
    final pivot = Offset(w * 0.5, h * 0.57);
    canvas.translate(pivot.dx, pivot.dy);
    canvas.rotate(leafSway);
    canvas.translate(-pivot.dx, -pivot.dy);

    final stemPaint = Paint()
      ..color = AppColors.deepForest
      ..strokeWidth = w * 0.036
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(w * 0.5, h * 0.58),
      Offset(w * 0.5, h * 0.25),
      stemPaint,
    );

    // 4 botanical leaves in layered greens
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.43),
      length: w * 0.23,
      width: w * 0.125,
      angle: -2.45,
      color: AppColors.sageGreen,
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.40),
      length: w * 0.24,
      width: w * 0.13,
      angle: -0.62,
      color: AppColors.deepForest,
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.29),
      length: w * 0.20,
      width: w * 0.115,
      angle: -2.25,
      color: AppColors.sageGreen,
    );
    _drawLeaf(
      canvas,
      base: Offset(w * 0.5, h * 0.27),
      length: w * 0.21,
      width: w * 0.115,
      angle: -0.85,
      color: const Color(0xFFA2C9B4),
    );
    canvas.restore();

    // Terracotta pot body
    final potPath = Path()
      ..moveTo(w * 0.30, h * 0.59)
      ..lineTo(w * 0.70, h * 0.59)
      ..lineTo(w * 0.64, h * 0.85)
      ..quadraticBezierTo(w * 0.625, h * 0.90, w * 0.56, h * 0.90)
      ..lineTo(w * 0.44, h * 0.90)
      ..quadraticBezierTo(w * 0.375, h * 0.90, w * 0.36, h * 0.85)
      ..close();

    final potPaint = Paint()..color = AppColors.softTerracotta;
    canvas.drawPath(potPath, potPaint);

    // Subtle pot rim in Soft Ivory with warm border
    final rimRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.255, h * 0.535, w * 0.49, h * 0.08),
      Radius.circular(w * 0.045),
    );
    canvas.drawRRect(rimRect, Paint()..color = AppColors.softIvory);
    canvas.drawRRect(
      rimRect,
      Paint()
        ..color = AppColors.softBorder
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012,
    );

    // Friendly face: rosy cheeks, eyes, and smile
    final cheekPaint = Paint()
      ..color = const Color(0xFFE7AD98).withValues(alpha: 0.85);
    canvas.drawCircle(Offset(w * 0.38, h * 0.755), w * 0.026, cheekPaint);
    canvas.drawCircle(Offset(w * 0.62, h * 0.755), w * 0.026, cheekPaint);

    final facePaint = Paint()..color = AppColors.deepForest;
    canvas.drawCircle(Offset(w * 0.43, h * 0.72), w * 0.022, facePaint);
    canvas.drawCircle(Offset(w * 0.57, h * 0.72), w * 0.022, facePaint);

    final smilePaint = Paint()
      ..color = AppColors.deepForest
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.745),
        width: w * 0.095,
        height: h * 0.075,
      ),
      0.2,
      math.pi - 0.4,
      false,
      smilePaint,
    );
  }

  void _drawLeaf(
    Canvas canvas, {
    required Offset base,
    required double length,
    required double width,
    required double angle,
    required Color color,
  }) {
    canvas.save();
    canvas.translate(base.dx, base.dy);
    canvas.rotate(angle);

    final leafPath = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(length * 0.52, -width, length, 0)
      ..quadraticBezierTo(length * 0.52, width, 0, 0)
      ..close();

    canvas.drawPath(leafPath, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _PlantMascotPainter oldDelegate) {
    return oldDelegate.leafSway != leafSway;
  }
}
