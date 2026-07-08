import 'package:design_system/src/theme/app_colors.dart';
import 'package:design_system/src/theme/app_colors_theme.dart';
import 'package:design_system/src/theme/app_typography_theme.dart';
import 'package:flutter/material.dart';

/// Extension on BuildContext for accessing design system through theme.
///
/// This uses Flutter's ThemeExtension system, which:
/// - Integrates properly with Flutter's theme system
/// - Doesn't create new objects on every access (more efficient)
/// - Supports theme transitions and animations
/// - Works with hot reload
/// - Allows theme overrides per widget tree
///
/// Usage:
/// ```dart
/// Text(
///   'Hello World',
///   style: context.appTypography.h3Bold.copyWith(
///     color: context.appColors.primary,
///   ),
/// )
/// ```
extension ThemeExtension on BuildContext {
  /// Access design system colors through theme.
  ///
  /// This retrieves colors from the theme, which means:
  /// - Colors adapt automatically when theme changes
  /// - No object creation overhead
  /// - Integrates with Material theme system
  AppColorsTheme get appColors {
    final theme = Theme.of(this).extension<AppColorsTheme>();
    assert(
      theme != null,
      'AppColorsTheme not found in theme. '
      'Make sure to add it to ThemeData.extensions',
    );
    return theme!;
  }

  /// Access design system typography through theme.
  ///
  /// This retrieves typography from the theme, which means:
  /// - Typography adapts automatically when theme changes
  /// - No object creation overhead
  /// - Integrates with Material theme system
  AppTypographyTheme get appTypography {
    final theme = Theme.of(this).extension<AppTypographyTheme>();
    assert(
      theme != null,
      'AppTypographyTheme not found in theme. '
      'Make sure to add it to ThemeData.extensions',
    );
    return theme!;
  }
}

/// TextStyle color extension with semantic color helpers.
///
/// Provides convenient methods to apply semantic colors to text styles.
extension TextStyleColorExtension on TextStyle {
  /// Apply a color to this TextStyle.
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Apply primary text color.
  TextStyle get primaryColor => copyWith(color: AppColors.textColor90);

  /// Apply secondary text color.
  TextStyle get secondaryColor => copyWith(color: AppColors.textColor60);

  /// Apply tertiary text color.
  TextStyle get tertiaryColor => copyWith(color: AppColors.textColor40);

  /// Apply white text color.
  TextStyle get whiteColor => copyWith(color: AppColors.white);

  /// Apply brand primary text color.
  TextStyle get brandPrimaryColor => copyWith(color: AppColors.primaryDark);

  /// Apply brand secondary text color.
  TextStyle get brandSecondaryColor => copyWith(color: AppColors.secondary);

  /// Apply info text color.
  TextStyle get infoColor => copyWith(color: AppColors.info);

  /// Apply success text color.
  TextStyle get successColor => copyWith(color: AppColors.success);

  /// Apply warning text color.
  TextStyle get warningColor => copyWith(color: AppColors.warning);

  /// Apply danger text color.
  TextStyle get dangerColor => copyWith(color: AppColors.error);
}
