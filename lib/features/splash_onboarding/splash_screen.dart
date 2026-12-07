import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/local_storage/garden_state_provider.dart';
import '../main_shell/main_shell_screen.dart';
import 'onboarding_screen.dart';
import 'plant_mascot.dart';

/// Calm centered splash screen that loads local Hive state and transitions
/// smoothly into Onboarding (first launch) or the 3-tab main shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.minimumDuration = const Duration(milliseconds: 1100),
  });

  final Duration minimumDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _introController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _introController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _introController, curve: Curves.easeOutCubic),
    );

    _introController.forward();
    _bootstrap();
  }

  @override
  void dispose() {
    _introController.dispose();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    final provider = context.read<GardenStateProvider>();
    await Future.wait([
      provider.loadInitialData(),
      Future<void>.delayed(widget.minimumDuration),
    ]);
    if (!mounted) return;

    final destination = provider.progress.onboardingCompleted
        ? const MainShellScreen()
        : const OnboardingScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, _, _) => destination,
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
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 224,
                    height: 224,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.softMintTint.withValues(alpha: 0.65),
                    ),
                    child: Center(
                      child: Container(
                        width: 164,
                        height: 164,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.softMintTint,
                        ),
                        child: const Center(
                          child: PlantMascot(size: 126),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Text(
                    AppConstants.appName,
                    textDirection: TextDirection.ltr,
                    style: textTheme.headlineLarge?.copyWith(
                      color: AppColors.deepForest,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ازرع إنجازاتك',
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppColors.mutedSageGray,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
