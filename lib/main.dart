import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage/garden_state_provider.dart';
import 'features/main_shell/main_shell_screen.dart';
import 'features/splash_onboarding/onboarding_screen.dart';
import 'features/splash_onboarding/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StudyBloomApp());
}

class StudyBloomApp extends StatelessWidget {
  const StudyBloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GardenStateProvider(),
      child: MaterialApp(
        title: AppConstants.appNameArabic,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },
        initialRoute: AppConstants.routeSplash,
        routes: {
          AppConstants.routeSplash: (_) => const SplashScreen(),
          AppConstants.routeOnboarding: (_) => const OnboardingScreen(),
          AppConstants.routeMainShell: (_) => const MainShellScreen(),
        },
      ),
    );
  }
}
