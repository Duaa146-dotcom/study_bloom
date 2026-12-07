import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

/// Cute central cottage nestled in the middle of the interactive garden.
///
/// Uses [AppAssets.cottageMain] if available and falls back to a handcrafted
/// vector cottage matching the calm botanical palette.
class CottageWidget extends StatefulWidget {
  const CottageWidget({
    super.key,
    this.size = 156,
  });

  final double size;

  @override
  State<CottageWidget> createState() => _CottageWidgetState();
}

class _CottageWidgetState extends State<CottageWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tapController;
  late final Animation<double> _tapScale;

  @override
  void initState() {
    super.initState();
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _tapScale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.06), weight: 45),
      TweenSequenceItem(tween: Tween(begin: 1.06, end: 1.0), weight: 55),
    ]).animate(
      CurvedAnimation(parent: _tapController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'كوخ الحديقة',
      child: GestureDetector(
        onTap: () => _tapController.forward(from: 0),
        behavior: HitTestBehavior.opaque,
        child: ScaleTransition(
          scale: _tapScale,
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Image.asset(
              AppAssets.cottageMain,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => CustomPaint(
                painter: _CottagePainter(),
                size: Size.square(widget.size),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CottagePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground shadow oval
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.88),
        width: w * 0.78,
        height: h * 0.12,
      ),
      Paint()..color = AppColors.sageGreen.withValues(alpha: 0.22),
    );

    // Chimney on the right side of the roof
    final chimneyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.65, h * 0.16, w * 0.10, h * 0.20),
      Radius.circular(w * 0.015),
    );
    canvas.drawRRect(
      chimneyRect,
      Paint()..color = AppColors.softTerracotta,
    );
    // Chimney top rim
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.635, h * 0.145, w * 0.13, h * 0.035),
        Radius.circular(w * 0.015),
      ),
      Paint()..color = AppColors.deepForest,
    );

    // Soft white smoke puffs above chimney
    final smokePaint = Paint()..color = AppColors.softIvory.withValues(alpha: 0.88);
    canvas.drawCircle(Offset(w * 0.70, h * 0.10), w * 0.032, smokePaint);
    canvas.drawCircle(Offset(w * 0.74, h * 0.065), w * 0.044, smokePaint);

    // Cottage walls
    final wallRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.21, h * 0.45, w * 0.58, h * 0.41),
      bottomLeft: Radius.circular(w * 0.06),
      bottomRight: Radius.circular(w * 0.06),
    );
    canvas.drawRRect(wallRect, Paint()..color = AppColors.softIvory);

    // Subtle wall shadow under the eaves
    canvas.drawRect(
      Rect.fromLTWH(w * 0.21, h * 0.45, w * 0.58, h * 0.045),
      Paint()..color = AppColors.softBorder.withValues(alpha: 0.6),
    );

    // Terracotta pitched roof
    final roofPath = Path()
      ..moveTo(w * 0.14, h * 0.47)
      ..lineTo(w * 0.50, h * 0.18)
      ..lineTo(w * 0.86, h * 0.47)
      ..close();
    canvas.drawPath(roofPath, Paint()..color = AppColors.softTerracotta);

    // Deep forest green roof eaves
    final eavesPaint = Paint()
      ..color = AppColors.deepForest
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.042
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final eavesPath = Path()
      ..moveTo(w * 0.13, h * 0.47)
      ..lineTo(w * 0.50, h * 0.18)
      ..lineTo(w * 0.87, h * 0.47);
    canvas.drawPath(eavesPath, eavesPaint);

    // Circular attic window
    final atticCenter = Offset(w * 0.50, h * 0.34);
    canvas.drawCircle(atticCenter, w * 0.062, Paint()..color = AppColors.deepForest);
    canvas.drawCircle(atticCenter, w * 0.044, Paint()..color = AppColors.softIvory);
    canvas.drawCircle(atticCenter, w * 0.025, Paint()..color = AppColors.sageGreen);

    // Arched terracotta front door
    final doorRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.43, h * 0.62, w * 0.14, h * 0.24),
      topLeft: Radius.circular(w * 0.07),
      topRight: Radius.circular(w * 0.07),
    );
    canvas.drawRRect(doorRect, Paint()..color = AppColors.deepForest);
    final innerDoorRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.445, h * 0.635, w * 0.11, h * 0.225),
      topLeft: Radius.circular(w * 0.055),
      topRight: Radius.circular(w * 0.055),
    );
    canvas.drawRRect(innerDoorRect, Paint()..color = AppColors.softTerracotta);
    // White doorknob
    canvas.drawCircle(
      Offset(w * 0.532, h * 0.755),
      w * 0.012,
      Paint()..color = AppColors.softIvory,
    );

    // Left and right cozy windows
    _drawWindow(canvas, w, h, w * 0.26);
    _drawWindow(canvas, w, h, w * 0.62);

    // Cozy bushes flanking the cottage base
    _drawBushCluster(canvas, Offset(w * 0.21, h * 0.84), w * 0.062, flip: false);
    _drawBushCluster(canvas, Offset(w * 0.79, h * 0.84), w * 0.062, flip: true);
  }

  void _drawWindow(Canvas canvas, double w, double h, double leftX) {
    final winWidth = w * 0.12;
    final winHeight = h * 0.12;
    final topY = h * 0.61;

    // Frame
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(leftX, topY, winWidth, winHeight),
        topLeft: Radius.circular(w * 0.03),
        topRight: Radius.circular(w * 0.03),
      ),
      Paint()..color = AppColors.deepForest,
    );
    // Glass
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(
          leftX + w * 0.012,
          topY + w * 0.012,
          winWidth - w * 0.024,
          winHeight - w * 0.024,
        ),
        topLeft: Radius.circular(w * 0.02),
        topRight: Radius.circular(w * 0.02),
      ),
      Paint()..color = AppColors.softMintTint,
    );
    // Crossbars
    final barPaint = Paint()
      ..color = AppColors.deepForest
      ..strokeWidth = w * 0.010;
    canvas.drawLine(
      Offset(leftX + winWidth / 2, topY),
      Offset(leftX + winWidth / 2, topY + winHeight),
      barPaint,
    );
    canvas.drawLine(
      Offset(leftX, topY + winHeight / 2),
      Offset(leftX + winWidth, topY + winHeight / 2),
      barPaint,
    );

    // Window flower box
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          leftX - w * 0.008,
          topY + winHeight - w * 0.005,
          winWidth + w * 0.016,
          h * 0.028,
        ),
        Radius.circular(w * 0.012),
      ),
      Paint()..color = AppColors.softTerracotta,
    );
    // Tiny greenery & blossoms in the flower box
    canvas.drawCircle(
      Offset(leftX + winWidth * 0.25, topY + winHeight - w * 0.008),
      w * 0.016,
      Paint()..color = AppColors.sageGreen,
    );
    canvas.drawCircle(
      Offset(leftX + winWidth * 0.55, topY + winHeight - w * 0.010),
      w * 0.018,
      Paint()..color = AppColors.sageGreen,
    );
    canvas.drawCircle(
      Offset(leftX + winWidth * 0.80, topY + winHeight - w * 0.007),
      w * 0.015,
      Paint()..color = AppColors.softIvory,
    );
  }

  void _drawBushCluster(
    Canvas canvas,
    Offset center,
    double radius, {
    required bool flip,
  }) {
    final dir = flip ? -1.0 : 1.0;
    canvas.drawCircle(
      center,
      radius,
      Paint()..color = AppColors.sageGreen,
    );
    canvas.drawCircle(
      Offset(center.dx + dir * radius * 0.72, center.dy + radius * 0.22),
      radius * 0.72,
      Paint()..color = AppColors.softMintTint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
