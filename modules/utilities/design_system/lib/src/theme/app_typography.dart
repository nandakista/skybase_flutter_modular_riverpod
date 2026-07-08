import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:resources/gen/fonts.gen.dart';

/// Design tokens for typography based on Figma design system.
///
/// This class contains all typography styles with proper font sizes, weights,
/// and line heights to ensure consistency across the application.
///
/// All styles use Open Sans font family and follow the design system specs.
class AppTypography {
  AppTypography._();

  // ============================================
  // HEADING STYLES
  // ============================================

  /// H1 Bold - 40px, Bold (700), line height 1.36
  static const TextStyle h1Bold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 1.36,
  );

  /// H1 Semibold - 40px, Semibold (600), line height 1.36
  static const TextStyle h1Semibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 40,
    fontWeight: FontWeight.w600,
    height: 1.36,
  );

  /// H1 Regular - 40px, Regular (400), line height 1.36
  static const TextStyle h1Regular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 40,
    fontWeight: FontWeight.w400,
    height: 1.36,
  );

  /// H2 Bold - 32px, Bold (700), line height 1.25
  static const TextStyle h2Bold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  /// H2 Semibold - 32px, Semibold (600), line height 1.25
  static const TextStyle h2Semibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  /// H2 Regular - 32px, Regular (400), line height 1.25
  static const TextStyle h2Regular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 32,
    fontWeight: FontWeight.w400,
    height: 1.25,
  );

  /// H3 Bold - 24px, Bold (700), line height 1.33
  static const TextStyle h3Bold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
  );

  /// H3 Semibold - 24px, Semibold (600), line height 1.33
  static const TextStyle h3Semibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.33,
  );

  /// H3 Regular - 24px, Regular (400), line height 1.33
  static const TextStyle h3Regular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.33,
  );

  /// H4 Bold - 20px, Bold (700), line height 1.4
  static const TextStyle h4Bold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  /// H4 Semibold - 20px, Semibold (600), line height 1.4
  static const TextStyle h4Semibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  /// H4 Regular - 20px, Regular (400), line height 1.4
  static const TextStyle h4Regular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  // ============================================
  // BODY STYLES
  // ============================================

  /// Body Large Bold - 16px, Bold (700), line height 1.5
  static const TextStyle bodyLargeBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  /// Body Large Semibold - 16px, Semibold (600), line height 1.5
  static const TextStyle bodyLargeSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  /// Body Large Regular - 16px, Regular (400), line height 1.5
  static const TextStyle bodyLargeRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Body Medium Bold - 14px, Bold (700), line height 1.43
  static const TextStyle bodyMediumBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.43,
  );

  /// Body Medium Semibold - 14px, Semibold (600), line height 1.43
  static const TextStyle bodyMediumSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
  );

  /// Body Medium Regular - 14px, Regular (400), line height 1.43
  static const TextStyle bodyMediumRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
  );

  /// Body Small Bold - 12px, Bold (700), line height 1.43
  static const TextStyle bodySmallBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w700,
  );

  /// Body Small Semibold - 12px, Semibold (600), line height 1.43
  static const TextStyle bodySmallSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  /// Body Small Regular - 12px, Regular (400), line height 1.43
  static const TextStyle bodySmallRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // ============================================
  // LABEL STYLES
  // ============================================

  /// Label Large Bold - 12px, Bold (700), line height 1.5
  static const TextStyle labelLargeBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  /// Label Large Semibold - 12px, Semibold (600), line height 1.5
  static const TextStyle labelLargeSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  /// Label Large Regular - 12px, Regular (400), line height 1.5
  static const TextStyle labelLargeRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  /// Label Medium Bold - 10px, Bold (700), line height 1.4
  static const TextStyle labelMediumBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  /// Label Medium Semibold - 10px, Semibold (600), line height 1.4
  static const TextStyle labelMediumSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  /// Label Medium Regular - 10px, Regular (400), line height 1.4
  static const TextStyle labelMediumRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  /// Label Small Bold - 8px, Bold (700), line height 1.35
  static const TextStyle labelSmallBold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 8,
    fontWeight: FontWeight.w700,
    height: 1.35,
  );

  /// Label Small Semibold - 8px, Semibold (600), line height 1.35
  static const TextStyle labelSmallSemibold = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 8,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  /// Label Small Regular - 8px, Regular (400), line height 1.35
  static const TextStyle labelSmallRegular = TextStyle(
    fontFamily: FontFamily.openSans,
    package: Assets.package,
    fontSize: 8,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );
}
