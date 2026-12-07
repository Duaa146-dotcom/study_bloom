import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/local_storage/garden_state_provider.dart';
import '../main_shell/main_shell_screen.dart';
import 'plant_mascot.dart';

/// First-time gentle Arabic onboarding screen explaining how tasks and study
/// sessions grow the user's personal garden.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool _isCompleting = false;

  Future<void> _completeAndEnterGarden() async {
    if (_isCompleting) return;
    setState(() => _isCompleting = true);

    await context.read<GardenStateProvider>().completeOnboarding();
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, _, _) => const MainShellScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.warmPaper,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: _isCompleting
                              ? null
                              : _completeAndEnterGarden,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.mutedSageGray,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                          ),
                          child: Text(
                            'تخطي',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.mutedSageGray,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _OnboardingGardenCard(),
                      const Spacer(),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              'أهلًا بك في حديقتك الصغيرة',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineMedium?.copyWith(
                                color: AppColors.deepForest,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.eco_rounded,
                            color: AppColors.sageGreen,
                            size: 24,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'كل مهمة تنجزها وجلسة تذاكرها تساعد نباتاتك تكبر وتزهر في حديقتك الخاصة، بدون تعقيد.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.mutedSageGray,
                            height: 1.65,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _isCompleting
                              ? null
                              : _completeAndEnterGarden,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.deepForest,
                            foregroundColor: AppColors.softIvory,
                            shape: const StadiumBorder(),
                            elevation: 0,
                          ),
                          child: _isCompleting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: AppColors.softIvory,
                                  ),
                                )
                              : Text(
                                  'ابدأ حديقتك',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.softIvory,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _OnboardingGardenCard extends StatelessWidget {
  const _OnboardingGardenCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.softIvory,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.softBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepForest.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          aspectRatio: 1.16,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _GardenBackdropPainter(),
                ),
              ),
              const Align(
                alignment: Alignment(-0.24, 0.25),
                child: PlantMascot(size: 136),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GardenBackdropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft mint sky backdrop
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = AppColors.softMintTint,
    );

    // Warm circular glow behind the mascot
    canvas.drawCircle(
      Offset(w * 0.48, h * 0.48),
      w * 0.34,
      Paint()..color = AppColors.warmPaper.withValues(alpha: 0.72),
    );

    // Gentle clouds
    _drawCloud(canvas, Offset(w * 0.24, h * 0.24), w * 0.12);
    _drawCloud(canvas, Offset(w * 0.74, h * 0.21), w * 0.11);

    // Back rolling hill
    final backHill = Path()
      ..moveTo(0, h * 0.70)
      ..quadraticBezierTo(w * 0.35, h * 0.62, w * 0.72, h * 0.69)
      ..quadraticBezierTo(w * 0.88, h * 0.72, w, h * 0.68)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(backHill, Paint()..color = AppColors.gardenMeadow);

    // Foreground meadow mound
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.80),
        width: w * 0.82,
        height: h * 0.30,
      ),
      Paint()..color = AppColors.gardenMeadowLight,
    );

    // Dashed planting spot on the right side
    final spotRect = Rect.fromCenter(
      center: Offset(w * 0.69, h * 0.75),
      width: w * 0.20,
      height: h * 0.11,
    );
    _drawDashedOval(
      canvas,
      spotRect,
      Paint()
        ..color = AppColors.sageGreen.withValues(alpha: 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Tiny sprouting seedling inside the dashed spot
    final sproutBase = Offset(w * 0.69, h * 0.74);
    final stemPaint = Paint()
      ..color = AppColors.deepForest
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      sproutBase,
      Offset(sproutBase.dx, sproutBase.dy - h * 0.085),
      stemPaint,
    );
    _drawTinyLeaf(
      canvas,
      Offset(sproutBase.dx, sproutBase.dy - h * 0.065),
      length: w * 0.055,
      width: w * 0.025,
      angle: -2.55,
      color: AppColors.sageGreen,
    );
    _drawTinyLeaf(
      canvas,
      Offset(sproutBase.dx, sproutBase.dy - h * 0.07),
      length: w * 0.055,
      width: w * 0.025,
      angle: -0.58,
      color: const Color(0xFFA2C9B4),
    );

    // Two tiny decorative blossoms
    _drawBlossomDot(canvas, Offset(w * 0.18, h * 0.74));
    _drawBlossomDot(canvas, Offset(w * 0.84, h * 0.68));
  }

  void _drawCloud(Canvas canvas, Offset center, double width) {
    final paint = Paint()..color = AppColors.softIvory.withValues(alpha: 0.92);
    final h = width * 0.42;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: width, height: h),
        Radius.circular(h / 2),
      ),
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx - width * 0.14, center.dy - h * 0.25),
      h * 0.46,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx + width * 0.12, center.dy - h * 0.18),
      h * 0.36,
      paint,
    );
  }

  void _drawDashedOval(Canvas canvas, Rect rect, Paint paint) {
    const int dashCount = 16;
    const double step = (math.pi * 2) / dashCount;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(rect, i * step, step * 0.55, false, paint);
    }
  }

  void _drawTinyLeaf(
    Canvas canvas,
    Offset base, {
    required double length,
    required double width,
    required double angle,
    required Color color,
  }) {
    canvas.save();
    canvas.translate(base.dx, base.dy);
    canvas.rotate(angle);
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(length * 0.5, -width, length, 0)
      ..quadraticBezierTo(length * 0.5, width, 0, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.restore();
  }

  void _drawBlossomDot(Canvas canvas, Offset center) {
    canvas.drawCircle(center, 4.2, Paint()..color = AppColors.softIvory);
    canvas.drawCircle(center, 2.0, Paint()..color = AppColors.softTerracotta);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
