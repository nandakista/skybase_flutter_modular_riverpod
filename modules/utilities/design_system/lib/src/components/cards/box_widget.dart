import 'package:flutter/material.dart';

class BoxWidget extends StatelessWidget {
  const BoxWidget({
    super.key,
    required this.child,
    this.margin,
    this.padding,
    this.borderRadius,
    this.radius = 12,
    this.width,
    this.height,
    this.onPressed,
    this.color,
    this.gradient,
    this.borderColor,
    this.elevation = 4,
    this.boxShadow,
    this.useCard = false,
    this.enableShadow = true,
    this.borderWidth,
    this.alignment,
  });

  final Widget? child;
  final EdgeInsetsGeometry? margin, padding;
  final BorderRadius? borderRadius;
  final double radius;
  final double? width;
  final double? height;
  final VoidCallback? onPressed;
  final Color? color;
  final bool enableShadow;
  final Color? borderColor;
  final Gradient? gradient;
  final double elevation;
  final List<BoxShadow>? boxShadow;
  final bool useCard;
  final double? borderWidth;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    Widget body = InkWell(
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      onTap: onPressed,
      child: Container(
        margin: margin,
        padding: padding ?? const EdgeInsets.all(8),
        height: height,
        width: width,
        alignment: alignment,
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).scaffoldBackgroundColor,
          gradient: gradient,
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
          border: (borderColor != null || borderWidth != null)
              ? Border.all(
                  color: borderColor ?? Colors.grey.shade300,
                  width: borderWidth ?? 1,
                )
              : null,
          boxShadow: enableShadow
              ? (boxShadow ??
                    [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ])
              : boxShadow,
        ),
        child: child,
      ),
    );

    if (useCard) {
      return Card(
        color: color,
        margin: margin,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
        ),
        elevation: elevation,
        child: body,
      );
    } else {
      return body;
    }
  }
}
