import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.iconPath,
    required this.child,
    required this.onTap,
    this.iconColor,
    this.iconHeight,
    this.iconWidth,
    this.trailing,
  });

  final String iconPath;
  final Widget child;
  final double? iconWidth;
  final double? iconHeight;
  final Color? iconColor;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Row(
          spacing: 12,
          children: [
            PrimaryImage(
              src: iconPath,
              color: iconColor,
              height: iconHeight ?? 16,
              width: iconWidth,
            ),
            Expanded(child: child),
            if (trailing != null) trailing!,
            const Icon(Icons.keyboard_arrow_right, size: 16),
          ],
        ),
      ),
    );
  }
}
