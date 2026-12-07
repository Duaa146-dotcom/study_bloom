import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// Full-bleed cozy botanical landscape for the Interactive Garden screen.
///
/// Renders warm paper sky, soft drifting clouds, layered sage meadow hills,
/// a subtle circular clearing around the cottage, a curved stepping-stone path,
/// and gentle grass tufts & tiny blossoms.
class GardenBackgroundLayer extends StatelessWidget {
  const GardenBackgroundLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _GardenBackgroundPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _GardenBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Warm Paper sky base
    final skyPaint = Paint()..color = AppColors.warmPaper;
    canvas.drawRect(Offset.zero & size, skyPaint);

    // 2. Soft fluffy clouds in the upper sky
    _drawCloud(canvas, Offset(w * 0.20, h * 0.17), w * 0.16);
    _drawCloud(canvas, Offset(w * 0.78, h * 0.20), w * 0.13);

    // 3. Back rolling hill (softest mint tint)
    final backHillPath = Path()
      ..moveTo(0, h * 0.30)
      ..quadraticBezierTo(w * 0.28, h * 0.24, w * 0.56, h * 0.29)
      ..quadraticBezierTo(w * 0.82, h * 0.33, w, h * 0.27)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      backHillPath,
      Paint()..color = AppColors.softMintTint.withValues(alpha: 0.78),
    );

    // 4. Mid meadow hill (calm sage meadow light)
    final midHillPath = Path()
      ..moveTo(0, h * 0.36)
      ..quadraticBezierTo(w * 0.34, h * 0.31, w * 0.68, h * 0.35)
      ..quadraticBezierTo(w * 0.88, h * 0.37, w, h * 0.33)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      midHillPath,
      Paint()..color = AppColors.gardenMeadow.withValues(alpha: 0.65),
    );

    // 5. Soft circular meadow clearing around the central cottage
    final clearingCenter = Offset(w * 0.50, h * 0.53);
    canvas.drawOval(
      Rect.fromCenter(
        center: clearingCenter,
        width: w * 0.90,
        height: h * 0.42,
      ),
      Paint()..color = AppColors.gardenMeadowLight.withValues(alpha: 0.72),
    );

    canvas.drawOval(
      Rect.fromCenter(
        center: clearingCenter,
        width: w * 0.72,
        height: h * 0.32,
      ),
      Paint()..color = AppColors.gardenMeadow.withValues(alpha: 0.48),
    );

    // 6. Foreground gentle hill at the very bottom (under the floating nav bar)
    final frontHillPath = Path()
      ..moveTo(0, h * 0.86)
      ..quadraticBezierTo(w * 0.35, h * 0.82, w * 0.68, h * 0.87)
      ..quadraticBezierTo(w * 0.86, h * 0.90, w, h * 0.85)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      frontHillPath,
      Paint()..color = AppColors.softMintTint.withValues(alpha: 0.65),
    );

    // 7. Curved warm stepping-stone path leading down from the cottage door
    _drawSteppingPath(canvas, w, h);

    // 8. Subtle grass tufts and tiny blossoms
    _drawGrassTuft(canvas, Offset(w * 0.30, h * 0.31), w * 0.026);
    _drawGrassTuft(canvas, Offset(w * 0.71, h * 0.30), w * 0.024);
    _drawGrassTuft(canvas, Offset(w * 0.14, h * 0.43), w * 0.028);
    _drawGrassTuft(canvas, Offset(w * 0.86, h * 0.46), w * 0.028);
    _drawGrassTuft(canvas, Offset(w * 0.18, h * 0.69), w * 0.028);
    _drawGrassTuft(canvas, Offset(w * 0.82, h * 0.72), w * 0.028);

    _drawTinyFlower(canvas, Offset(w * 0.22, h * 0.40));
    _drawTinyFlower(canvas, Offset(w * 0.78, h * 0.42));
    _drawTinyFlower(canvas, Offset(w * 0.74, h * 0.68));
    _drawTinyFlower(canvas, Offset(w * 0.28, h * 0.74));
  }

  void _drawCloud(Canvas canvas, Offset center, double width) {
    final paint = Paint()..color = AppColors.softIvory.withValues(alpha: 0.85);
    final h = width * 0.32;

    final path = Path()
      ..moveTo(center.dx - width * 0.46, center.dy + h * 0.35)
      ..quadraticBezierTo(
        center.dx - width * 0.48,
        center.dy - h * 0.05,
        center.dx - width * 0.22,
        center.dy - h * 0.08,
      )
      ..quadraticBezierTo(
        center.dx - width * 0.08,
        center.dy - h * 0.58,
        center.dx + width * 0.16,
        center.dy - h * 0.24,
      )
      ..quadraticBezierTo(
        center.dx + width * 0.48,
        center.dy - h * 0.20,
        center.dx + width * 0.46,
        center.dy + h * 0.35,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  void _drawSteppingPath(Canvas canvas, double w, double h) {
    final pathStroke = Paint()
      ..color = AppColors.gardenPath.withValues(alpha: 0.80)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round;

    final gardenPath = Path()
      ..moveTo(w * 0.50, h * 0.55)
      ..cubicTo(
        w * 0.48,
        h * 0.63,
        w * 0.55,
        h * 0.70,
        w * 0.49,
        h * 0.79,
      );
    canvas.drawPath(gardenPath, pathStroke);

    final stonePaint = Paint()
      ..color = AppColors.softBorder.withValues(alpha: 0.65);
    final stones = [
      Rect.fromCenter(center: Offset(w * 0.49, h * 0.59), width: w * 0.075, height: h * 0.016),
      Rect.fromCenter(center: Offset(w * 0.52, h * 0.63), width: w * 0.068, height: h * 0.015),
      Rect.fromCenter(center: Offset(w * 0.53, h * 0.67), width: w * 0.078, height: h * 0.016),
      Rect.fromCenter(center: Offset(w * 0.51, h * 0.72), width: w * 0.064, height: h * 0.014),
      Rect.fromCenter(center: Offset(w * 0.48, h * 0.75), width: w * 0.072, height: h * 0.015),
    ];
    for (final stone in stones) {
      canvas.drawOval(stone, stonePaint);
    }
  }

  void _drawGrassTuft(Canvas canvas, Offset base, double size) {
    final paint = Paint()
      ..color = AppColors.sageGreen.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(base, Offset(base.dx - size * 0.55, base.dy - size * 0.85), paint);
    canvas.drawLine(base, Offset(base.dx + size * 0.10, base.dy - size), paint);
    canvas.drawLine(base, Offset(base.dx + size * 0.65, base.dy - size * 0.75), paint);
  }

  void _drawTinyFlower(Canvas canvas, Offset center) {
    canvas.drawCircle(
      center,
      4.5,
      Paint()..color = AppColors.softIvory.withValues(alpha: 0.9),
    );
    canvas.drawCircle(
      center,
      2.0,
      Paint()..color = AppColors.softTerracotta.withValues(alpha: 0.85),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
