import 'dart:io';

import 'package:flutter/material.dart';
import 'package:third_parties/ui.dart';

class BottomSheetHelper {
  static Future<T?> adaptive<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool isScrollControlled = true,
    Color? backgroundColor = Colors.transparent,
    Color? barrierColor,
    bool enableDrag = true,
    bool enabledBack = true,
    double? height,
    bool expand = false,
  }) async {
    return Platform.isIOS
        ? cupertino(
            context: context,
            barrierColor: barrierColor,
            enableDrag: enableDrag,
            expand: expand,
            isDismissible: isDismissible,
            isScrollControlled: isScrollControlled,
            enableBack: enabledBack,
            child: child,
          )
        : cupertino(
            context: context,
            barrierColor: barrierColor,
            enableDrag: enableDrag,
            expand: expand,
            isDismissible: isDismissible,
            enableBack: enabledBack,
            child: child,
          );
  }

  static Future<T?> basic<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool isScrollControlled = true,
    Color? backgroundColor = Colors.transparent,
    Color? barrierColor,
    bool enableDrag = true,
    bool enableBack = true,
  }) async {
    return await showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor,
      barrierColor: barrierColor,
      enableDrag: enableDrag,

      builder: (btmContext) => PopScope(
        canPop: enableBack,
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height - 250,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  static Future<T?> rounded<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool isScrollControlled = true,
    Color? backgroundColor = Colors.transparent,
    Color? barrierColor,
    bool enableDrag = true,
    double? height,
    bool expand = false,
  }) async {
    return await showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      isScrollControlled: isScrollControlled,
      backgroundColor: backgroundColor,
      enableDrag: enableDrag,
      barrierColor: barrierColor,
      builder: (btmContext) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height - 50,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: child,
            ),
          ),
        );
      },
    );
  }

  static Future<T?> bar<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool isScrollControlled = true,
    Color? backgroundColor,
    Color? barrierColor,
    bool expand = false,
  }) async {
    return await showBarModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      expand: expand,
      backgroundColor: backgroundColor,
      barrierColor: barrierColor ?? Colors.black54,
      builder: (btmContext) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: child,
      ),
    );
  }

  static Future<T?> cupertino<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool isScrollControlled = true,
    bool enableDrag = true,
    bool enableBack = true,
    bool expand = false,
    Color? barrierColor,
  }) async {
    return await showCupertinoModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      topRadius: const Radius.circular(24),
      duration: const Duration(milliseconds: 600),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      barrierColor: barrierColor ?? Colors.black54,
      expand: expand,
      bounce: true,
      builder: (btmContext) => PopScope(
        canPop: enableBack,
        child: Material(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: 0,
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  height: 6,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.only(top: 12), child: child),
            ],
          ),
        ),
      ),
    );
  }

  static Future<T?> material<T>({
    required BuildContext context,
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    bool enableBack = true,
    bool expand = false,
    Color? barrierColor,
  }) async {
    return await showMaterialModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      duration: const Duration(milliseconds: 600),
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor ?? Colors.black54,
      expand: expand,
      bounce: true,
      builder: (btmContext) => PopScope(
        canPop: enableBack,
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          margin: const EdgeInsets.only(top: 60),
          child: child,
        ),
      ),
    );
  }
}
