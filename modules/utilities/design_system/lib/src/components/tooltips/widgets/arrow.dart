import 'package:design_system/src/components/tooltips/widgets/corner.dart';
import 'package:design_system/src/components/tooltips/enum/tooltip_position.dart';
import 'package:design_system/src/components/tooltips/widgets/triangle.dart';
import 'package:flutter/material.dart';

/// Loads the arrow from the paint code and applies the correct transformations
/// color, rotation and mirroring
class Arrow extends StatelessWidget {
  const Arrow({
    required this.color,
    required this.position,
    this.width = 16.0,
    this.height = 10.0,
    super.key,
  });
  final Color color;
  final TooltipPosition position;
  final double width;
  final double height;

  /// Returns either the center triangle or the corner triangle
  CustomPainter? _getElement(bool isArrow) {
    return isArrow ? Triangle(color: color) : Corner(color: color);
  }

  /// Applies the transformation to the triangle
  Widget _getTriangle() {
    double scaleX = 1;
    double scaleY = 1;
    var isArrow = false;
    var quarterTurns = 0;

    switch (position) {
      case TooltipPosition.topStart:
        break;
      case TooltipPosition.topCenter:
        quarterTurns = 0;
        isArrow = true;
      case TooltipPosition.topEnd:
        scaleX = -1;
      case TooltipPosition.bottomStart:
        scaleY = -1;
      case TooltipPosition.bottomCenter:
        quarterTurns = 2;
        isArrow = true;
      case TooltipPosition.bottomEnd:
        scaleX = -1;
        scaleY = -1;
      case TooltipPosition.leftStart:
        scaleY = -1;
        quarterTurns = 3;
      case TooltipPosition.leftCenter:
        quarterTurns = 3;
        isArrow = true;
      case TooltipPosition.leftEnd:
        quarterTurns = 3;
      case TooltipPosition.rightStart:
        quarterTurns = 1;
      case TooltipPosition.rightCenter:
        quarterTurns = 1;
        isArrow = true;
      case TooltipPosition.rightEnd:
        quarterTurns = 1;
        scaleY = -1;
    }

    return Transform.scale(
      scaleX: scaleX,
      scaleY: scaleY,
      child: RotatedBox(
        quarterTurns: quarterTurns,
        child: CustomPaint(
          size: Size(width, height),
          painter: _getElement(isArrow),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _getTriangle();
  }
}
