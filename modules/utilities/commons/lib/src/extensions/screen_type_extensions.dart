import 'package:flutter/material.dart';

extension ScreenTypeExtension on BuildContext {
  bool get isMobile => MediaQuery.sizeOf(this).width < 600;

  bool get isSmallTab => MediaQuery.sizeOf(this).width >= 600;

  bool get isLargeTab => MediaQuery.sizeOf(this).width >= 768;

  bool get isTab => isSmallTab || isLargeTab;
}
