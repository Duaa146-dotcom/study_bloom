import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../data/local_storage/garden_state_provider.dart';

/// First-time gentle Arabic onboarding placeholder ready for full polish.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmPaper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: AppColors.softMintTint,
                  borderRadius: BorderRadius.circular(36),
                ),
                child: const Icon(
                  Icons.yard_rounded,
                  size: 56,
                  color: AppColors.sageGreen,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'أهلاً بك في حديقة الدراسة',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'أنجز مهامك البسيطة وادرس بهدوء حسب مزاجك، لتنمو نباتاتك وتزهر حول بيتك الصغير دون أي ضغط.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.mutedSageGray,
                    ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<GardenStateProvider>().completeOnboarding();
                    if (!context.mounted) return;
                    Navigator.of(context).pushReplacementNamed(
                      AppConstants.routeMainShell,
                    );
                  },
                  child: const Text('ابدأ رحلتك الهادئة'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
