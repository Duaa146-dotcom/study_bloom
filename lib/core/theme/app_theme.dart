import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Calm botanical ThemeData configured for Arabic RTL interfaces.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.cairoTextTheme();

    final textTheme = baseTextTheme.copyWith(
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        color: AppColors.warmCharcoal,
        fontWeight: FontWeight.w700,
        fontSize: 26,
        height: 1.35,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        color: AppColors.warmCharcoal,
        fontWeight: FontWeight.w700,
        fontSize: 22,
        height: 1.35,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        color: AppColors.warmCharcoal,
        fontWeight: FontWeight.w700,
        fontSize: 18,
        height: 1.4,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        color: AppColors.warmCharcoal,
        fontWeight: FontWeight.w600,
        fontSize: 16,
        height: 1.4,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        color: AppColors.warmCharcoal,
        fontWeight: FontWeight.w500,
        fontSize: 15,
        height: 1.5,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        color: AppColors.mutedSageGray,
        fontWeight: FontWeight.w400,
        fontSize: 14,
        height: 1.5,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        color: AppColors.softIvory,
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
    );

    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.sageGreen,
      onPrimary: AppColors.softIvory,
      primaryContainer: AppColors.softMintTint,
      onPrimaryContainer: AppColors.deepForest,
      secondary: AppColors.softTerracotta,
      onSecondary: AppColors.softIvory,
      secondaryContainer: AppColors.warmPaper,
      onSecondaryContainer: AppColors.warmCharcoal,
      surface: AppColors.softIvory,
      onSurface: AppColors.warmCharcoal,
      surfaceContainerLowest: AppColors.softIvory,
      surfaceContainerLow: AppColors.warmPaper,
      outline: AppColors.softBorder,
      error: AppColors.softTerracotta,
      onError: AppColors.softIvory,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmPaper,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.warmPaper,
        foregroundColor: AppColors.warmCharcoal,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: AppColors.softIvory,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.softBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.sageGreen,
          foregroundColor: AppColors.softIvory,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.deepForest,
          side: const BorderSide(color: AppColors.softBorder, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.softIvory,
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.mutedSageGray),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.softBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.softBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.sageGreen, width: 1.5),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.sageGreen;
          }
          return AppColors.softIvory;
        }),
        checkColor: WidgetStateProperty.all(AppColors.softIvory),
        side: const BorderSide(color: AppColors.sageGreen, width: 1.6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.softBorder,
        thickness: 1,
      ),
    );
  }
}
