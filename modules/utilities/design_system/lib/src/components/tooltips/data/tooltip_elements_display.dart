import 'package:design_system/design_system.dart';
import 'package:design_system/src/components/tooltips/data/element_box.dart';
import 'package:flutter/material.dart';

/// [ToolTipElementsDisplay] holds the size, position and style
/// for the tooltip and the arrow.
class ToolTipElementsDisplay {
  final ElementBox bubble;
  final ElementBox arrow;
  final TooltipPosition position;
  final BorderRadiusGeometry? radius;

  ToolTipElementsDisplay({
    required this.bubble,
    required this.arrow,
    required this.position,
    this.radius,
  });
}
