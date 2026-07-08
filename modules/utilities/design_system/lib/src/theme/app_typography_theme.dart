import 'package:design_system/src/theme/app_typography.dart';
import 'package:flutter/material.dart';

/// Theme extension for design system typography following Flutter best practices.
///
/// This integrates with Flutter's theme system properly and provides
/// efficient access to typography styles.
///
/// Usage:
/// ```dart
/// final typography = Theme.of(context).extension<AppTypographyTheme>()!;
/// Text('Title', style: typography.h3Bold)
/// ```
///
/// Or with the extension:
/// ```dart
/// Text('Title', style: context.appTypography.h3Bold)
/// ```
@immutable
class AppTypographyTheme extends ThemeExtension<AppTypographyTheme> {
  const AppTypographyTheme({
    // Heading Styles
    required this.h1Bold,
    required this.h1Semibold,
    required this.h1Regular,
    required this.h2Bold,
    required this.h2Semibold,
    required this.h2Regular,
    required this.h3Bold,
    required this.h3Semibold,
    required this.h3Regular,
    required this.h4Bold,
    required this.h4Semibold,
    required this.h4Regular,
    // Body Styles
    required this.bodyLargeBold,
    required this.bodyLargeSemibold,
    required this.bodyLargeRegular,
    required this.bodyMediumBold,
    required this.bodyMediumSemibold,
    required this.bodyMediumRegular,
    required this.bodySmallBold,
    required this.bodySmallSemibold,
    required this.bodySmallRegular,
    // Label Styles
    required this.labelLargeBold,
    required this.labelLargeSemibold,
    required this.labelLargeRegular,
    required this.labelMediumBold,
    required this.labelMediumSemibold,
    required this.labelMediumRegular,
    required this.labelSmallBold,
    required this.labelSmallSemibold,
    required this.labelSmallRegular,
  });

  // ============================================
  // HEADING STYLES
  // ============================================

  /// H1 Bold - 40px, Bold (700), line height 1.36
  final TextStyle h1Bold;

  /// H1 Semibold - 40px, Semibold (600), line height 1.36
  final TextStyle h1Semibold;

  /// H1 Regular - 40px, Regular (400), line height 1.36
  final TextStyle h1Regular;

  /// H2 Bold - 32px, Bold (700), line height 1.25
  final TextStyle h2Bold;

  /// H2 Semibold - 32px, Semibold (600), line height 1.25
  final TextStyle h2Semibold;

  /// H2 Regular - 32px, Regular (400), line height 1.25
  final TextStyle h2Regular;

  /// H3 Bold - 24px, Bold (700), line height 1.33
  final TextStyle h3Bold;

  /// H3 Semibold - 24px, Semibold (600), line height 1.33
  final TextStyle h3Semibold;

  /// H3 Regular - 24px, Regular (400), line height 1.33
  final TextStyle h3Regular;

  /// H4 Bold - 20px, Bold (700), line height 1.4
  final TextStyle h4Bold;

  /// H4 Semibold - 20px, Semibold (600), line height 1.4
  final TextStyle h4Semibold;

  /// H4 Regular - 20px, Regular (400), line height 1.4
  final TextStyle h4Regular;

  // ============================================
  // BODY STYLES
  // ============================================

  /// Body Large Bold - 16px, Bold (700), line height 1.5
  final TextStyle bodyLargeBold;

  /// Body Large Semibold - 16px, Semibold (600), line height 1.5
  final TextStyle bodyLargeSemibold;

  /// Body Large Regular - 16px, Regular (400), line height 1.5
  final TextStyle bodyLargeRegular;

  /// Body Medium Bold - 14px, Bold (700), line height 1.43
  final TextStyle bodyMediumBold;

  /// Body Medium Semibold - 14px, Semibold (600), line height 1.43
  final TextStyle bodyMediumSemibold;

  /// Body Medium Regular - 14px, Regular (400), line height 1.43
  final TextStyle bodyMediumRegular;

  /// Body Small Bold - 12px, Bold (700)
  final TextStyle bodySmallBold;

  /// Body Small Semibold - 12px, Semibold (600)
  final TextStyle bodySmallSemibold;

  /// Body Small Regular - 12px, Regular (400)
  final TextStyle bodySmallRegular;

  // ============================================
  // LABEL STYLES
  // ============================================

  /// Label Large Bold - 12px, Bold (700), line height 1.5
  final TextStyle labelLargeBold;

  /// Label Large Semibold - 12px, Semibold (600), line height 1.5
  final TextStyle labelLargeSemibold;

  /// Label Large Regular - 12px, Regular (400), line height 1.5
  final TextStyle labelLargeRegular;

  /// Label Medium Bold - 10px, Bold (700), line height 1.4
  final TextStyle labelMediumBold;

  /// Label Medium Semibold - 10px, Semibold (600), line height 1.4
  final TextStyle labelMediumSemibold;

  /// Label Medium Regular - 10px, Regular (400), line height 1.4
  final TextStyle labelMediumRegular;

  /// Label Small Bold - 8px, Bold (700), line height 1.35
  final TextStyle labelSmallBold;

  /// Label Small Semibold - 8px, Semibold (600), line height 1.35
  final TextStyle labelSmallSemibold;

  /// Label Small Regular - 8px, Regular (400), line height 1.35
  final TextStyle labelSmallRegular;

  // ============================================
  // DEFAULT TYPOGRAPHY
  // ============================================

  /// Default typography based on design system.
  static const AppTypographyTheme defaultTypography = AppTypographyTheme(
    // Heading Styles
    h1Bold: AppTypography.h1Bold,
    h1Semibold: AppTypography.h1Semibold,
    h1Regular: AppTypography.h1Regular,
    h2Bold: AppTypography.h2Bold,
    h2Semibold: AppTypography.h2Semibold,
    h2Regular: AppTypography.h2Regular,
    h3Bold: AppTypography.h3Bold,
    h3Semibold: AppTypography.h3Semibold,
    h3Regular: AppTypography.h3Regular,
    h4Bold: AppTypography.h4Bold,
    h4Semibold: AppTypography.h4Semibold,
    h4Regular: AppTypography.h4Regular,
    // Body Styles
    bodyLargeBold: AppTypography.bodyLargeBold,
    bodyLargeSemibold: AppTypography.bodyLargeSemibold,
    bodyLargeRegular: AppTypography.bodyLargeRegular,
    bodyMediumBold: AppTypography.bodyMediumBold,
    bodyMediumSemibold: AppTypography.bodyMediumSemibold,
    bodyMediumRegular: AppTypography.bodyMediumRegular,
    bodySmallBold: AppTypography.bodySmallBold,
    bodySmallSemibold: AppTypography.bodySmallSemibold,
    bodySmallRegular: AppTypography.bodySmallRegular,
    // Label Styles
    labelLargeBold: AppTypography.labelLargeBold,
    labelLargeSemibold: AppTypography.labelLargeSemibold,
    labelLargeRegular: AppTypography.labelLargeRegular,
    labelMediumBold: AppTypography.labelMediumBold,
    labelMediumSemibold: AppTypography.labelMediumSemibold,
    labelMediumRegular: AppTypography.labelMediumRegular,
    labelSmallBold: AppTypography.labelSmallBold,
    labelSmallSemibold: AppTypography.labelSmallSemibold,
    labelSmallRegular: AppTypography.labelSmallRegular,
  );

  // ============================================
  // THEME EXTENSION OVERRIDES
  // ============================================

  @override
  ThemeExtension<AppTypographyTheme> copyWith({
    TextStyle? h1Bold,
    TextStyle? h1Semibold,
    TextStyle? h1Regular,
    TextStyle? h2Bold,
    TextStyle? h2Semibold,
    TextStyle? h2Regular,
    TextStyle? h3Bold,
    TextStyle? h3Semibold,
    TextStyle? h3Regular,
    TextStyle? h4Bold,
    TextStyle? h4Semibold,
    TextStyle? h4Regular,
    TextStyle? bodyLargeBold,
    TextStyle? bodyLargeSemibold,
    TextStyle? bodyLargeRegular,
    TextStyle? bodyMediumBold,
    TextStyle? bodyMediumSemibold,
    TextStyle? bodyMediumRegular,
    TextStyle? bodySmallBold,
    TextStyle? bodySmallSemibold,
    TextStyle? bodySmallRegular,
    TextStyle? labelLargeBold,
    TextStyle? labelLargeSemibold,
    TextStyle? labelLargeRegular,
    TextStyle? labelMediumBold,
    TextStyle? labelMediumSemibold,
    TextStyle? labelMediumRegular,
    TextStyle? labelSmallBold,
    TextStyle? labelSmallSemibold,
    TextStyle? labelSmallRegular,
  }) {
    return AppTypographyTheme(
      h1Bold: h1Bold ?? this.h1Bold,
      h1Semibold: h1Semibold ?? this.h1Semibold,
      h1Regular: h1Regular ?? this.h1Regular,
      h2Bold: h2Bold ?? this.h2Bold,
      h2Semibold: h2Semibold ?? this.h2Semibold,
      h2Regular: h2Regular ?? this.h2Regular,
      h3Bold: h3Bold ?? this.h3Bold,
      h3Semibold: h3Semibold ?? this.h3Semibold,
      h3Regular: h3Regular ?? this.h3Regular,
      h4Bold: h4Bold ?? this.h4Bold,
      h4Semibold: h4Semibold ?? this.h4Semibold,
      h4Regular: h4Regular ?? this.h4Regular,
      bodyLargeBold: bodyLargeBold ?? this.bodyLargeBold,
      bodyLargeSemibold: bodyLargeSemibold ?? this.bodyLargeSemibold,
      bodyLargeRegular: bodyLargeRegular ?? this.bodyLargeRegular,
      bodyMediumBold: bodyMediumBold ?? this.bodyMediumBold,
      bodyMediumSemibold: bodyMediumSemibold ?? this.bodyMediumSemibold,
      bodyMediumRegular: bodyMediumRegular ?? this.bodyMediumRegular,
      bodySmallBold: bodySmallBold ?? this.bodySmallBold,
      bodySmallSemibold: bodySmallSemibold ?? this.bodySmallSemibold,
      bodySmallRegular: bodySmallRegular ?? this.bodySmallRegular,
      labelLargeBold: labelLargeBold ?? this.labelLargeBold,
      labelLargeSemibold: labelLargeSemibold ?? this.labelLargeSemibold,
      labelLargeRegular: labelLargeRegular ?? this.labelLargeRegular,
      labelMediumBold: labelMediumBold ?? this.labelMediumBold,
      labelMediumSemibold: labelMediumSemibold ?? this.labelMediumSemibold,
      labelMediumRegular: labelMediumRegular ?? this.labelMediumRegular,
      labelSmallBold: labelSmallBold ?? this.labelSmallBold,
      labelSmallSemibold: labelSmallSemibold ?? this.labelSmallSemibold,
      labelSmallRegular: labelSmallRegular ?? this.labelSmallRegular,
    );
  }

  @override
  ThemeExtension<AppTypographyTheme> lerp(
    covariant ThemeExtension<AppTypographyTheme>? other,
    double t,
  ) {
    if (other is! AppTypographyTheme) {
      return this;
    }
    return AppTypographyTheme(
      h1Bold: TextStyle.lerp(h1Bold, other.h1Bold, t)!,
      h1Semibold: TextStyle.lerp(h1Semibold, other.h1Semibold, t)!,
      h1Regular: TextStyle.lerp(h1Regular, other.h1Regular, t)!,
      h2Bold: TextStyle.lerp(h2Bold, other.h2Bold, t)!,
      h2Semibold: TextStyle.lerp(h2Semibold, other.h2Semibold, t)!,
      h2Regular: TextStyle.lerp(h2Regular, other.h2Regular, t)!,
      h3Bold: TextStyle.lerp(h3Bold, other.h3Bold, t)!,
      h3Semibold: TextStyle.lerp(h3Semibold, other.h3Semibold, t)!,
      h3Regular: TextStyle.lerp(h3Regular, other.h3Regular, t)!,
      h4Bold: TextStyle.lerp(h4Bold, other.h4Bold, t)!,
      h4Semibold: TextStyle.lerp(h4Semibold, other.h4Semibold, t)!,
      h4Regular: TextStyle.lerp(h4Regular, other.h4Regular, t)!,
      bodyLargeBold: TextStyle.lerp(bodyLargeBold, other.bodyLargeBold, t)!,
      bodyLargeSemibold: TextStyle.lerp(
        bodyLargeSemibold,
        other.bodyLargeSemibold,
        t,
      )!,
      bodyLargeRegular: TextStyle.lerp(
        bodyLargeRegular,
        other.bodyLargeRegular,
        t,
      )!,
      bodyMediumBold: TextStyle.lerp(bodyMediumBold, other.bodyMediumBold, t)!,
      bodyMediumSemibold: TextStyle.lerp(
        bodyMediumSemibold,
        other.bodyMediumSemibold,
        t,
      )!,
      bodyMediumRegular: TextStyle.lerp(
        bodyMediumRegular,
        other.bodyMediumRegular,
        t,
      )!,
      bodySmallBold: TextStyle.lerp(bodySmallBold, other.bodySmallBold, t)!,
      bodySmallSemibold: TextStyle.lerp(
        bodySmallSemibold,
        other.bodySmallSemibold,
        t,
      )!,
      bodySmallRegular: TextStyle.lerp(
        bodySmallRegular,
        other.bodySmallRegular,
        t,
      )!,
      labelLargeBold: TextStyle.lerp(labelLargeBold, other.labelLargeBold, t)!,
      labelLargeSemibold: TextStyle.lerp(
        labelLargeSemibold,
        other.labelLargeSemibold,
        t,
      )!,
      labelLargeRegular: TextStyle.lerp(
        labelLargeRegular,
        other.labelLargeRegular,
        t,
      )!,
      labelMediumBold: TextStyle.lerp(
        labelMediumBold,
        other.labelMediumBold,
        t,
      )!,
      labelMediumSemibold: TextStyle.lerp(
        labelMediumSemibold,
        other.labelMediumSemibold,
        t,
      )!,
      labelMediumRegular: TextStyle.lerp(
        labelMediumRegular,
        other.labelMediumRegular,
        t,
      )!,
      labelSmallBold: TextStyle.lerp(labelSmallBold, other.labelSmallBold, t)!,
      labelSmallSemibold: TextStyle.lerp(
        labelSmallSemibold,
        other.labelSmallSemibold,
        t,
      )!,
      labelSmallRegular: TextStyle.lerp(
        labelSmallRegular,
        other.labelSmallRegular,
        t,
      )!,
    );
  }
}
