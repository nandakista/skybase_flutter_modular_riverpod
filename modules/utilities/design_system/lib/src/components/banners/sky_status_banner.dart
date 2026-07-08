import 'package:resources/resources.dart';
import 'package:design_system/src/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/ui.dart';

/// Status banner types for different notification states.
enum SkyStatusBannerType {
  /// Information banner with blue styling.
  info,

  /// Success banner with green styling.
  success,
}

/// Status banner component for displaying notifications and feedback.
///
/// A banner component that displays information or success messages with
/// appropriate icons and colors. Extends Material Design 3 Card component.
///
/// Example:
/// ```dart
/// SkyStatusBanner(
///   type: SkyStatusBannerType.info,
///   child: Text('Pastikan semua data sudah benar'),
/// )
/// ```
///
/// ```dart
/// SkyStatusBanner(
///   type: SkyStatusBannerType.success,
///   child: Text('Data berhasil disimpan'),
/// )
/// ```
class SkyStatusBanner extends StatelessWidget {
  const SkyStatusBanner({
    required this.type,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.iconSize = 20,
    this.iconAssetOverride,
    this.backgroundColorOverride,
    this.borderColorOverride,
    this.iconColorOverride,
    super.key,
  });

  final SkyStatusBannerType type;
  final Widget child;
  final EdgeInsets padding;
  final double iconSize;
  final String? iconAssetOverride;
  final Color? backgroundColorOverride;
  final Color? borderColorOverride;
  final Color? iconColorOverride;

  @override
  Widget build(BuildContext context) {
    final style = _SkyStatusBannerStyle.fromType(type);
    final backgroundColor = backgroundColorOverride ?? style.backgroundColor;
    final borderColor = borderColorOverride ?? style.borderColor;
    final iconAsset = iconAssetOverride ?? style.iconAsset;
    final iconColor = iconColorOverride;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            package: 'resources',
            iconAsset,
            width: iconSize,
            height: iconSize,
            colorFilter: iconColor != null
                ? ColorFilter.mode(iconColor, BlendMode.srcIn)
                : null,
          ),
          const SizedBox(width: 8),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _SkyStatusBannerStyle {
  const _SkyStatusBannerStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.iconAsset,
  });

  factory _SkyStatusBannerStyle.fromType(SkyStatusBannerType type) {
    switch (type) {
      case SkyStatusBannerType.success:
        return _SkyStatusBannerStyle(
          backgroundColor: AppColors.successSurface,
          borderColor: AppColors.success,
          iconAsset: Assets.icons.general.circleChecklist.path,
        );
      case SkyStatusBannerType.info:
        return _SkyStatusBannerStyle(
          backgroundColor: AppColors.infoSurface,
          borderColor: AppColors.info,
          iconAsset: Assets.icons.general.signInfo.path,
        );
    }
  }

  final Color backgroundColor;
  final Color borderColor;
  final String iconAsset;
}
