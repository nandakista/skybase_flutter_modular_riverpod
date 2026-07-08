import 'package:design_system/src/theme/app_colors.dart';
import 'package:flutter/material.dart';

@immutable
class AppColorsTheme extends ThemeExtension<AppColorsTheme> {
  const AppColorsTheme({
    required this.primary,
    required this.primaryDark,
    required this.primaryDarkest,
    required this.secondary,
    required this.black,
    required this.white,
    required this.scaffoldBackgroundColor,
    required this.success,
    required this.successSurface,
    required this.warning,
    required this.warningSurface,
    required this.error,
    required this.errorSurface,
    required this.info,
    required this.infoSurface,
    required this.empty,
    required this.emptySurface,
    required this.primarySurface,
    required this.primarySurfaceAlt,
    required this.shadesPrimary10,
    required this.shadesPrimary20,
    required this.shadesPrimary30,
    required this.shadesPrimary40,
    required this.shadesPrimary50,
    required this.shadesPrimary60,
    required this.shadesPrimary70,
    required this.shadesPrimary80,
    required this.shadesPrimary90,
    required this.shadesPrimary100,
    required this.shadesPrimaryLight10,
    required this.shadesPrimaryLight20,
    required this.shadesPrimaryLight30,
    required this.shadesPrimaryLight40,
    required this.shadesPrimaryLight50,
    required this.shadesPrimaryLight60,
    required this.shadesPrimaryLight70,
    required this.shadesPrimaryLight80,
    required this.shadesPrimaryLight90,
    required this.shadesPrimaryLight100,
    required this.textColor10,
    required this.textColor20,
    required this.textColor30,
    required this.textColor40,
    required this.textColor50,
    required this.textColor60,
    required this.textColor70,
    required this.textColor80,
    required this.textColor90,
    required this.textColor100,
    required this.neutral4,
    required this.neutral10,
    required this.neutral20,
    required this.neutral30,
    required this.neutral40,
    required this.neutral50,
    required this.neutral60,
    required this.neutral70,
    required this.neutral80,
    required this.neutral90,
    required this.neutral100,
    required this.gray05,
    required this.gray10,
    required this.gray20,
    required this.gray40,
    required this.gray60,
    required this.gray70,
    required this.gray80,
    required this.gray90,
    required this.gray100,
  });

  // ===================== CORE =====================
  final Color primary;
  final Color primaryDark;
  final Color primaryDarkest;
  final Color secondary;

  final Color black;
  final Color white;

  final Color scaffoldBackgroundColor;

  // ===================== STATUS =====================
  final Color success;
  final Color successSurface;
  final Color warning;
  final Color warningSurface;
  final Color error;
  final Color errorSurface;
  final Color info;
  final Color infoSurface;
  final Color empty;
  final Color emptySurface;

  // ===================== SURFACE =====================
  final Color primarySurface;
  final Color primarySurfaceAlt;

  // ===================== PRIMARY SHADES =====================
  final Color shadesPrimary10;
  final Color shadesPrimary20;
  final Color shadesPrimary30;
  final Color shadesPrimary40;
  final Color shadesPrimary50;
  final Color shadesPrimary60;
  final Color shadesPrimary70;
  final Color shadesPrimary80;
  final Color shadesPrimary90;
  final Color shadesPrimary100;

  final Color shadesPrimaryLight10;
  final Color shadesPrimaryLight20;
  final Color shadesPrimaryLight30;
  final Color shadesPrimaryLight40;
  final Color shadesPrimaryLight50;
  final Color shadesPrimaryLight60;
  final Color shadesPrimaryLight70;
  final Color shadesPrimaryLight80;
  final Color shadesPrimaryLight90;
  final Color shadesPrimaryLight100;

  // ===================== TEXT =====================
  final Color textColor10;
  final Color textColor20;
  final Color textColor30;
  final Color textColor40;
  final Color textColor50;
  final Color textColor60;
  final Color textColor70;
  final Color textColor80;
  final Color textColor90;
  final Color textColor100;

  // ===================== NEUTRAL =====================
  final Color neutral4;
  final Color neutral10;
  final Color neutral20;
  final Color neutral30;
  final Color neutral40;
  final Color neutral50;
  final Color neutral60;
  final Color neutral70;
  final Color neutral80;
  final Color neutral90;
  final Color neutral100;

  // ===================== GRAY =====================
  final Color gray05;
  final Color gray10;
  final Color gray20;
  final Color gray40;
  final Color gray60;
  final Color gray70;
  final Color gray80;
  final Color gray90;
  final Color gray100;

  // ===================== LIGHT THEME =====================
  static const AppColorsTheme light = AppColorsTheme(
    primary: AppColors.primary,
    primaryDark: AppColors.primaryDark,
    primaryDarkest: AppColors.primaryDarkest,
    secondary: AppColors.secondary,
    black: AppColors.black,
    white: AppColors.white,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    success: AppColors.success,
    successSurface: AppColors.successSurface,
    warning: AppColors.warning,
    warningSurface: AppColors.warningSurface,
    error: AppColors.error,
    errorSurface: AppColors.errorSurface,
    info: AppColors.info,
    infoSurface: AppColors.infoSurface,
    empty: AppColors.empty,
    emptySurface: AppColors.emptySurface,
    primarySurface: AppColors.primarySurface,
    primarySurfaceAlt: AppColors.primarySurfaceAlt,
    shadesPrimary10: AppColors.shadesPrimary10,
    shadesPrimary20: AppColors.shadesPrimary20,
    shadesPrimary30: AppColors.shadesPrimary30,
    shadesPrimary40: AppColors.shadesPrimary40,
    shadesPrimary50: AppColors.shadesPrimary50,
    shadesPrimary60: AppColors.shadesPrimary60,
    shadesPrimary70: AppColors.shadesPrimary70,
    shadesPrimary80: AppColors.shadesPrimary80,
    shadesPrimary90: AppColors.shadesPrimary90,
    shadesPrimary100: AppColors.shadesPrimary100,
    shadesPrimaryLight10: AppColors.shadesPrimaryLight10,
    shadesPrimaryLight20: AppColors.shadesPrimaryLight20,
    shadesPrimaryLight30: AppColors.shadesPrimaryLight30,
    shadesPrimaryLight40: AppColors.shadesPrimaryLight40,
    shadesPrimaryLight50: AppColors.shadesPrimaryLight50,
    shadesPrimaryLight60: AppColors.shadesPrimaryLight60,
    shadesPrimaryLight70: AppColors.shadesPrimaryLight70,
    shadesPrimaryLight80: AppColors.shadesPrimaryLight80,
    shadesPrimaryLight90: AppColors.shadesPrimaryLight90,
    shadesPrimaryLight100: AppColors.shadesPrimaryLight100,
    textColor10: AppColors.textColor10,
    textColor20: AppColors.textColor20,
    textColor30: AppColors.textColor30,
    textColor40: AppColors.textColor40,
    textColor50: AppColors.textColor50,
    textColor60: AppColors.textColor60,
    textColor70: AppColors.textColor70,
    textColor80: AppColors.textColor80,
    textColor90: AppColors.textColor90,
    textColor100: AppColors.textColor100,
    neutral4: AppColors.neutral4,
    neutral10: AppColors.neutral10,
    neutral20: AppColors.neutral20,
    neutral30: AppColors.neutral30,
    neutral40: AppColors.neutral40,
    neutral50: AppColors.neutral50,
    neutral60: AppColors.neutral60,
    neutral70: AppColors.neutral70,
    neutral80: AppColors.neutral80,
    neutral90: AppColors.neutral90,
    neutral100: AppColors.neutral100,
    gray05: AppColors.gray05,
    gray10: AppColors.gray10,
    gray20: AppColors.gray20,
    gray40: AppColors.gray40,
    gray60: AppColors.gray60,
    gray70: AppColors.gray70,
    gray80: AppColors.gray80,
    gray90: AppColors.gray90,
    gray100: AppColors.gray100,
  );

  @override
  ThemeExtension<AppColorsTheme> copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primaryDarkest,
    Color? secondary,
    Color? black,
    Color? white,
    Color? scaffoldBackgroundColor,
    Color? success,
    Color? successSurface,
    Color? warning,
    Color? warningSurface,
    Color? error,
    Color? errorSurface,
    Color? info,
    Color? infoSurface,
    Color? empty,
    Color? emptySurface,
    Color? primarySurface,
    Color? primarySurfaceAlt,
    Color? shadesPrimary10,
    Color? shadesPrimary20,
    Color? shadesPrimary30,
    Color? shadesPrimary40,
    Color? shadesPrimary50,
    Color? shadesPrimary60,
    Color? shadesPrimary70,
    Color? shadesPrimary80,
    Color? shadesPrimary90,
    Color? shadesPrimary100,
    Color? shadesPrimaryLight10,
    Color? shadesPrimaryLight20,
    Color? shadesPrimaryLight30,
    Color? shadesPrimaryLight40,
    Color? shadesPrimaryLight50,
    Color? shadesPrimaryLight60,
    Color? shadesPrimaryLight70,
    Color? shadesPrimaryLight80,
    Color? shadesPrimaryLight90,
    Color? shadesPrimaryLight100,
    Color? textColor10,
    Color? textColor20,
    Color? textColor30,
    Color? textColor40,
    Color? textColor50,
    Color? textColor60,
    Color? textColor70,
    Color? textColor80,
    Color? textColor90,
    Color? textColor100,
    Color? neutral4,
    Color? neutral10,
    Color? neutral20,
    Color? neutral30,
    Color? neutral40,
    Color? neutral50,
    Color? neutral60,
    Color? neutral70,
    Color? neutral80,
    Color? neutral90,
    Color? neutral100,
    Color? gray05,
    Color? gray10,
    Color? gray20,
    Color? gray40,
    Color? gray60,
    Color? gray70,
    Color? gray80,
    Color? gray90,
    Color? gray100,
  }) {
    return AppColorsTheme(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryDarkest: primaryDarkest ?? this.primaryDarkest,
      secondary: secondary ?? this.secondary,
      black: black ?? this.black,
      white: white ?? this.white,
      scaffoldBackgroundColor:
          scaffoldBackgroundColor ?? this.scaffoldBackgroundColor,
      success: success ?? this.success,
      successSurface: successSurface ?? this.successSurface,
      warning: warning ?? this.warning,
      warningSurface: warningSurface ?? this.warningSurface,
      error: error ?? this.error,
      errorSurface: errorSurface ?? this.errorSurface,
      info: info ?? this.info,
      infoSurface: infoSurface ?? this.infoSurface,
      empty: empty ?? this.empty,
      emptySurface: emptySurface ?? this.emptySurface,
      primarySurface: primarySurface ?? this.primarySurface,
      primarySurfaceAlt: primarySurfaceAlt ?? this.primarySurfaceAlt,
      shadesPrimary10: shadesPrimary10 ?? this.shadesPrimary10,
      shadesPrimary20: shadesPrimary20 ?? this.shadesPrimary20,
      shadesPrimary30: shadesPrimary30 ?? this.shadesPrimary30,
      shadesPrimary40: shadesPrimary40 ?? this.shadesPrimary40,
      shadesPrimary50: shadesPrimary50 ?? this.shadesPrimary50,
      shadesPrimary60: shadesPrimary60 ?? this.shadesPrimary60,
      shadesPrimary70: shadesPrimary70 ?? this.shadesPrimary70,
      shadesPrimary80: shadesPrimary80 ?? this.shadesPrimary80,
      shadesPrimary90: shadesPrimary90 ?? this.shadesPrimary90,
      shadesPrimary100: shadesPrimary100 ?? this.shadesPrimary100,
      shadesPrimaryLight10: shadesPrimaryLight10 ?? this.shadesPrimaryLight10,
      shadesPrimaryLight20: shadesPrimaryLight20 ?? this.shadesPrimaryLight20,
      shadesPrimaryLight30: shadesPrimaryLight30 ?? this.shadesPrimaryLight30,
      shadesPrimaryLight40: shadesPrimaryLight40 ?? this.shadesPrimaryLight40,
      shadesPrimaryLight50: shadesPrimaryLight50 ?? this.shadesPrimaryLight50,
      shadesPrimaryLight60: shadesPrimaryLight60 ?? this.shadesPrimaryLight60,
      shadesPrimaryLight70: shadesPrimaryLight70 ?? this.shadesPrimaryLight70,
      shadesPrimaryLight80: shadesPrimaryLight80 ?? this.shadesPrimaryLight80,
      shadesPrimaryLight90: shadesPrimaryLight90 ?? this.shadesPrimaryLight90,
      shadesPrimaryLight100:
          shadesPrimaryLight100 ?? this.shadesPrimaryLight100,
      textColor10: textColor10 ?? this.textColor10,
      textColor20: textColor20 ?? this.textColor20,
      textColor30: textColor30 ?? this.textColor30,
      textColor40: textColor40 ?? this.textColor40,
      textColor50: textColor50 ?? this.textColor50,
      textColor60: textColor60 ?? this.textColor60,
      textColor70: textColor70 ?? this.textColor70,
      textColor80: textColor80 ?? this.textColor80,
      textColor90: textColor90 ?? this.textColor90,
      textColor100: textColor100 ?? this.textColor100,
      neutral4: neutral4 ?? this.neutral4,
      neutral10: neutral10 ?? this.neutral10,
      neutral20: neutral20 ?? this.neutral20,
      neutral30: neutral30 ?? this.neutral30,
      neutral40: neutral40 ?? this.neutral40,
      neutral50: neutral50 ?? this.neutral50,
      neutral60: neutral60 ?? this.neutral60,
      neutral70: neutral70 ?? this.neutral70,
      neutral80: neutral80 ?? this.neutral80,
      neutral90: neutral90 ?? this.neutral90,
      neutral100: neutral100 ?? this.neutral100,
      gray05: gray05 ?? this.gray05,
      gray10: gray10 ?? this.gray10,
      gray20: gray20 ?? this.gray20,
      gray40: gray40 ?? this.gray40,
      gray60: gray60 ?? this.gray60,
      gray70: gray70 ?? this.gray70,
      gray80: gray80 ?? this.gray80,
      gray90: gray90 ?? this.gray90,
      gray100: gray100 ?? this.gray100,
    );
  }

  @override
  ThemeExtension<AppColorsTheme> lerp(
    covariant ThemeExtension<AppColorsTheme>? other,
    double t,
  ) {
    if (other is! AppColorsTheme) return this;

    return AppColorsTheme(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryDarkest: Color.lerp(primaryDarkest, other.primaryDarkest, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      black: Color.lerp(black, other.black, t)!,
      white: Color.lerp(white, other.white, t)!,
      scaffoldBackgroundColor: Color.lerp(
        scaffoldBackgroundColor,
        other.scaffoldBackgroundColor,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      successSurface: Color.lerp(successSurface, other.successSurface, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSurface: Color.lerp(warningSurface, other.warningSurface, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoSurface: Color.lerp(infoSurface, other.infoSurface, t)!,
      empty: Color.lerp(empty, other.empty, t)!,
      emptySurface: Color.lerp(emptySurface, other.emptySurface, t)!,
      primarySurface: Color.lerp(primarySurface, other.primarySurface, t)!,
      primarySurfaceAlt: Color.lerp(
        primarySurfaceAlt,
        other.primarySurfaceAlt,
        t,
      )!,
      shadesPrimary10: Color.lerp(shadesPrimary10, other.shadesPrimary10, t)!,
      shadesPrimary20: Color.lerp(shadesPrimary20, other.shadesPrimary20, t)!,
      shadesPrimary30: Color.lerp(shadesPrimary30, other.shadesPrimary30, t)!,
      shadesPrimary40: Color.lerp(shadesPrimary40, other.shadesPrimary40, t)!,
      shadesPrimary50: Color.lerp(shadesPrimary50, other.shadesPrimary50, t)!,
      shadesPrimary60: Color.lerp(shadesPrimary60, other.shadesPrimary60, t)!,
      shadesPrimary70: Color.lerp(shadesPrimary70, other.shadesPrimary70, t)!,
      shadesPrimary80: Color.lerp(shadesPrimary80, other.shadesPrimary80, t)!,
      shadesPrimary90: Color.lerp(shadesPrimary90, other.shadesPrimary90, t)!,
      shadesPrimary100: Color.lerp(
        shadesPrimary100,
        other.shadesPrimary100,
        t,
      )!,
      shadesPrimaryLight10: Color.lerp(
        shadesPrimaryLight10,
        other.shadesPrimaryLight10,
        t,
      )!,
      shadesPrimaryLight20: Color.lerp(
        shadesPrimaryLight20,
        other.shadesPrimaryLight20,
        t,
      )!,
      shadesPrimaryLight30: Color.lerp(
        shadesPrimaryLight30,
        other.shadesPrimaryLight30,
        t,
      )!,
      shadesPrimaryLight40: Color.lerp(
        shadesPrimaryLight40,
        other.shadesPrimaryLight40,
        t,
      )!,
      shadesPrimaryLight50: Color.lerp(
        shadesPrimaryLight50,
        other.shadesPrimaryLight50,
        t,
      )!,
      shadesPrimaryLight60: Color.lerp(
        shadesPrimaryLight60,
        other.shadesPrimaryLight60,
        t,
      )!,
      shadesPrimaryLight70: Color.lerp(
        shadesPrimaryLight70,
        other.shadesPrimaryLight70,
        t,
      )!,
      shadesPrimaryLight80: Color.lerp(
        shadesPrimaryLight80,
        other.shadesPrimaryLight80,
        t,
      )!,
      shadesPrimaryLight90: Color.lerp(
        shadesPrimaryLight90,
        other.shadesPrimaryLight90,
        t,
      )!,
      shadesPrimaryLight100: Color.lerp(
        shadesPrimaryLight100,
        other.shadesPrimaryLight100,
        t,
      )!,
      textColor10: Color.lerp(textColor10, other.textColor10, t)!,
      textColor20: Color.lerp(textColor20, other.textColor20, t)!,
      textColor30: Color.lerp(textColor30, other.textColor30, t)!,
      textColor40: Color.lerp(textColor40, other.textColor40, t)!,
      textColor50: Color.lerp(textColor50, other.textColor50, t)!,
      textColor60: Color.lerp(textColor60, other.textColor60, t)!,
      textColor70: Color.lerp(textColor70, other.textColor70, t)!,
      textColor80: Color.lerp(textColor80, other.textColor80, t)!,
      textColor90: Color.lerp(textColor90, other.textColor90, t)!,
      textColor100: Color.lerp(textColor100, other.textColor100, t)!,
      neutral4: Color.lerp(neutral4, other.neutral4, t)!,
      neutral10: Color.lerp(neutral10, other.neutral10, t)!,
      neutral20: Color.lerp(neutral20, other.neutral20, t)!,
      neutral30: Color.lerp(neutral30, other.neutral30, t)!,
      neutral40: Color.lerp(neutral40, other.neutral40, t)!,
      neutral50: Color.lerp(neutral50, other.neutral50, t)!,
      neutral60: Color.lerp(neutral60, other.neutral60, t)!,
      neutral70: Color.lerp(neutral70, other.neutral70, t)!,
      neutral80: Color.lerp(neutral80, other.neutral80, t)!,
      neutral90: Color.lerp(neutral90, other.neutral90, t)!,
      neutral100: Color.lerp(neutral100, other.neutral100, t)!,
      gray05: Color.lerp(gray05, other.gray05, t)!,
      gray10: Color.lerp(gray10, other.gray10, t)!,
      gray20: Color.lerp(gray20, other.gray20, t)!,
      gray40: Color.lerp(gray40, other.gray40, t)!,
      gray60: Color.lerp(gray60, other.gray60, t)!,
      gray70: Color.lerp(gray70, other.gray70, t)!,
      gray80: Color.lerp(gray80, other.gray80, t)!,
      gray90: Color.lerp(gray90, other.gray90, t)!,
      gray100: Color.lerp(gray100, other.gray100, t)!,
    );
  }
}
