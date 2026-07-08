import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    this.icon,
    this.iconAsset,
    required this.onTap,
    this.size = 36,
    this.backgroundColor,
    this.iconColor = Colors.white,
  }) : assert(
         iconAsset != null || icon != null,
         'Either iconAsset or icon must be provided',
       );

  final IconData? icon;
  final String? iconAsset;
  final VoidCallback onTap;
  final double size;
  final Color? backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? context.appColors.primary,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: icon != null
                ? Icon(icon, color: iconColor, size: size * 0.5)
                : iconAsset != null
                ? PrimaryImage(src: iconAsset, color: iconColor, height: size * 0.5,)
                : const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
