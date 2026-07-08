import 'dart:io';

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class BottomButtonScaffold extends StatelessWidget {
  const BottomButtonScaffold({
    super.key,
    required this.child,
    this.padding,
    this.color,
  });

  final Widget child;
  final EdgeInsets? padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return BoxWidget(
      radius: 0,
      color: color ?? AppColors.white,
      padding: EdgeInsets.zero,
      child: SafeArea(
        bottom: Platform.isAndroid ? false : true,
        minimum:
            padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: child,
      ),
    );
  }
}
