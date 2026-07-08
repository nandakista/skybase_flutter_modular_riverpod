import 'package:design_system/src/theme/app_colors.dart';
import 'package:design_system/src/theme/app_colors_theme.dart';
import 'package:design_system/src/theme/app_typography.dart';
import 'package:design_system/src/theme/app_typography_theme.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/fonts.gen.dart';

/// Application theme using Flutter's ThemeExtension best practices.
///
/// This theme uses Flutter's `ThemeExtension<T>` for proper integration:
/// 1. Proper theme system integration
/// 2. Efficient - no object creation on access
/// 3. Supports theme transitions and hot reload
/// 4. Allows theme overrides per widget tree
/// 5. Better integration with Material 3
///
/// Usage in app:
/// ```dart
/// MaterialApp(
///   theme: AppTheme.lightTheme,
///   darkTheme: AppTheme.darkTheme,
///   ...
/// )
/// ```
class AppTheme {
  AppTheme._();

  /// Light theme with design system extensions.
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: FontFamily.openSans,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      error: AppColors.error,
      onSurface: AppColors.textColor90,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    textTheme: _textTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
    textButtonTheme: _textButtonTheme,
    inputDecorationTheme: _inputDecorationTheme,
    cardTheme: _cardTheme,
    dividerTheme: _dividerTheme,
    appBarTheme: _appBarTheme,
    tabBarTheme: _tabBarTheme,
    // ✨ NEW: Design system extensions
    extensions: const <ThemeExtension<dynamic>>[
      AppColorsTheme.light,
      AppTypographyTheme.defaultTypography,
    ],
  );

  /// Dark theme with design system extensions.
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    fontFamily: FontFamily.openSans,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: AppColors.textColor90,
    ),
    scaffoldBackgroundColor: AppColors.textColor90,
    textTheme: _textTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
    textButtonTheme: _textButtonTheme,
    inputDecorationTheme: _inputDecorationTheme,
    cardTheme: _cardTheme,
    dividerTheme: _dividerTheme,
    tabBarTheme: _tabBarTheme,
    // ✨ NEW: Design system extensions
    extensions: const <ThemeExtension<dynamic>>[
      AppColorsTheme.light,
      AppTypographyTheme.defaultTypography,
    ],
  );

  /// Typography mapped to Material 3 text theme.
  static TextTheme get _textTheme => const TextTheme(
    // Display styles (largest headings)
    displayLarge: AppTypography.h1Bold,
    displayMedium: AppTypography.h1Regular,
    displaySmall: AppTypography.h2Bold,

    // Headline styles
    headlineLarge: AppTypography.h2Regular,
    headlineMedium: AppTypography.h3Bold,
    headlineSmall: AppTypography.h3Regular,

    // Title styles
    titleLarge: AppTypography.h4Bold,
    titleMedium: AppTypography.h4Regular,
    titleSmall: AppTypography.bodyLargeSemibold,

    // Body styles
    bodyLarge: AppTypography.bodyMediumRegular,
    bodyMedium: AppTypography.bodyMediumRegular,
    bodySmall: AppTypography.labelMediumRegular,

    // Label styles
    labelLarge: AppTypography.bodyMediumSemibold,
    labelMedium: AppTypography.labelLargeSemibold,
    labelSmall: AppTypography.labelMediumSemibold,
  );

  /// Elevated button theme with brand colors.
  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTypography.bodyLargeSemibold,
        ),
      );

  /// Outlined button theme with brand colors.
  static OutlinedButtonThemeData get _outlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primaryDark),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTypography.bodyLargeSemibold,
        ),
      );

  static DividerThemeData get _dividerTheme =>
      const DividerThemeData(color: Colors.black12, space: 0);

  static TabBarThemeData get _tabBarTheme => TabBarThemeData(
    dividerHeight: 0,
    dividerColor: AppColors.gray10,
    indicatorSize: TabBarIndicatorSize.tab,
    unselectedLabelColor: AppColors.textColor50,
    unselectedLabelStyle: AppTypography.bodyMediumRegular,
    labelStyle: AppTypography.bodyMediumBold.copyWith(color: AppColors.primary),
  );

  static AppBarThemeData get _appBarTheme => AppBarThemeData(
    scrolledUnderElevation: 0,
    elevation: 0,
    titleSpacing: 0,
    iconTheme: const IconThemeData(size: 18),
    titleTextStyle: AppTypography.bodyLargeBold.copyWith(
      color: AppColors.textColor90,
    ),
  );

  /// Text button theme.
  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: AppTypography.bodyLargeSemibold,
    ),
  );

  /// Input decoration theme with design system colors.
  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.gray20),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.gray20),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.primary, width: 1),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.error, width: 1),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    labelStyle: AppTypography.bodyMediumRegular,
    errorStyle: AppTypography.bodySmallRegular,
    hintStyle: AppTypography.bodyMediumRegular.copyWith(
      color: AppColors.textColor40,
    ),
  );

  /// Card theme with design system styling.
  static CardThemeData get _cardTheme => CardThemeData(
    elevation: 1,
    color: AppColors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}

/// Provides easy access to the configured [TextTheme] from a [BuildContext].
extension AppTextThemeExtension on BuildContext {
  TextTheme get text => Theme.of(this).textTheme;
}
