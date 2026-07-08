import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

enum SkySnackBarType { NORMAL, PRIMARY, SUCCESS, ERROR, WARNING }

abstract class SnackBarHelper {
  static void custom({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Color? backgroundColor,
    EdgeInsets? margin,
    EdgeInsets? padding,
    double? width,
    ShapeBorder? shape,
    double? elevation,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'txt_success',
      type: SkySnackBarType.NORMAL,
      behavior: behavior,
      action: action,
      backgroundColor: backgroundColor,
      width: width,
      elevation: elevation,
      shape: shape,
      margin: margin,
      padding: padding,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void normal({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'txt_success',
      type: SkySnackBarType.NORMAL,
      behavior: behavior,
      action: action,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void success({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'Success',
      type: SkySnackBarType.SUCCESS,
      behavior: behavior,
      action: action,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void primary({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'Success',
      type: SkySnackBarType.PRIMARY,
      behavior: behavior,
      action: action,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void error({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'Error',
      type: SkySnackBarType.ERROR,
      behavior: behavior,
      action: action,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void warning({
    required BuildContext context,
    required String? message,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    showDefaultSnackBar(
      context: context,
      message: message ?? 'Warning',
      type: SkySnackBarType.WARNING,
      behavior: behavior,
      action: action,
      duration: duration,
      prefixIcon: prefixIcon,
    );
  }

  static void showDefaultSnackBar({
    required BuildContext context,
    required String message,
    SkySnackBarType type = SkySnackBarType.NORMAL,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    EdgeInsets? margin,
    EdgeInsets? padding,
    Color? backgroundColor,
    double? width,
    ShapeBorder? shape,
    double? elevation,
    Duration duration = const Duration(seconds: 4),
    String? prefixIcon,
  }) {
    Color bgColor = switch (type) {
      SkySnackBarType.ERROR => Colors.red,
      SkySnackBarType.SUCCESS => Colors.green,
      SkySnackBarType.WARNING => Colors.orange,
      SkySnackBarType.NORMAL => backgroundColor ?? Colors.black,
      SkySnackBarType.PRIMARY => context.appColors.primary,
    };

    final snackBar = SnackBar(
      width: width,
      elevation: elevation,
      shape: shape,
      action: action,
      margin: margin,
      padding: padding,
      content: Row(
        spacing: 4,
        children: [
          if (prefixIcon != null)
            PrimaryImage(src: prefixIcon, color: Colors.white),
          Flexible(
            child: Text(message),
          ),
        ],
      ),
      behavior: behavior ?? SnackBarBehavior.floating,
      backgroundColor: bgColor,
      duration: duration,
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
