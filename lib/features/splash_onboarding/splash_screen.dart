import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/local_storage/garden_state_provider.dart';

/// Lightweight splash screen that loads local Hive state and routes
/// to onboarding (first launch) or the main 3-tab shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final provider = context.read<GardenStateProvider>();
    await provider.loadInitialData();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    final nextRoute = provider.progress.onboardingCompleted
        ? AppConstants.routeMainShell
        : AppConstants.routeOnboarding;
    Navigator.of(context).pushReplacementNamed(nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmPaper,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: AppColors.softMintTint,
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.eco_rounded,
                size: 44,
                color: AppColors.deepForest,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppConstants.appNameArabic,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'خطواتك الهادئة تنبت حديقة جميلة',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
