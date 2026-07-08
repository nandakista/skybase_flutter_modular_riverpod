import 'package:design_system/design_system.dart';
import 'package:resources/resources.dart';
import 'package:flutter/material.dart';

enum SkyActionChipSize { small, medium, large }

/// Convenience class for common action chip patterns.
class SkyActionChips {
  /// Creates a filter chip with count indicator
  static SkyActionChip filter({
    required String label,
    required VoidCallback onTap,
    int count = 0,
    bool isActive = false,
    String? iconAsset,
  }) {
    final displayLabel = count > 0 ? '$label: $count' : label;

    return SkyActionChip(
      label: displayLabel,
      onTap: onTap,
      iconAsset: iconAsset ?? Assets.icons.general.filter.path,
      showChevronDown: true,
      isActive: isActive,
    );
  }

  /// Creates a sort chip
  static SkyActionChip sort({
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
    String? iconAsset,
  }) {
    return SkyActionChip(
      label: label,
      onTap: onTap,
      iconAsset: iconAsset ?? Assets.icons.general.sortDown.path,
      showChevronDown: true,
      isActive: isActive,
    );
  }

  /// Creates a reset/clear chip
  static SkyActionChip reset({
    required String label,
    required VoidCallback onTap,
    String? iconAsset,
  }) {
    return SkyActionChip(
      // Reset chip is icon-only and circular.
      label: '',
      onTap: onTap,
      iconAsset: iconAsset ?? Assets.icons.general.close.path,
      showLabel: false,
      backgroundColor: Colors.transparent,
      borderColor: AppColors.gray20,
      foregroundColor: AppColors.gray60,
      size: SkyActionChipSize.small,
      padding: const EdgeInsets.all(8),
      borderRadius: 200,
      spacing: 4,
      width: 36,
      height: 36,
    );
  }
}

class SkyActionChip extends StatelessWidget {
  const SkyActionChip({
    required this.label,
    required this.onTap,
    this.iconAsset,
    this.icon,
    this.showChevronDown = false,
    this.showLabel = true,
    this.isActive = false,
    this.isOutlined = true,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.size = SkyActionChipSize.medium,
    this.padding,
    this.borderRadius,
    this.spacing,
    this.iconSize,
    this.width,
    this.height,
    super.key,
  }) : assert(
         iconAsset != null || icon != null || showChevronDown,
         'Either iconAsset, icon, or showChevronDown must be provided',
       );

  /// The text label to display
  final String label;

  /// Callback when chip is tapped
  final VoidCallback onTap;

  /// SVG asset path for the icon (alternative to icon)
  final String? iconAsset;

  /// Material icon (alternative to iconAsset)
  final IconData? icon;

  /// Whether to show chevron down icon (for dropdown-style chips)
  final bool showChevronDown;

  /// Whether to render the label text.
  final bool showLabel;

  /// Whether the chip is in active/selected state
  final bool isActive;

  /// Whether to use outlined style (true) or filled style (false)
  final bool isOutlined;

  /// Custom background color
  final Color? backgroundColor;

  /// Custom foreground/text color
  final Color? foregroundColor;

  /// Custom border color
  final Color? borderColor;

  /// Chip size variant
  final SkyActionChipSize size;

  /// Optional overrides for padding, border radius, spacing, icon size, and
  /// minimum dimensions.
  ///
  /// Useful for icon-only chips (e.g., circular reset).
  final EdgeInsets? padding;

  /// Override for corner radius.
  final double? borderRadius;

  /// Override for spacing between icon/label/chevron.
  final double? spacing;

  /// Override for icon size.
  final double? iconSize;

  /// Override for minimum width constraint.
  final double? width;

  /// Override for minimum height constraint.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final resolvedBackgroundColor = _getBackgroundColor();
    final resolvedForegroundColor = _getForegroundColor();
    final resolvedTextColor = _getTextColor();
    final resolvedBorderColor = _getBorderColor();
    final borderRadius = this.borderRadius ?? _borderRadiusForSize();
    final iconSize = this.iconSize ?? _iconSizeForSize();
    final spacing = this.spacing ?? _spacingForSize();
    final padding = this.padding ?? _paddingForSize();
    final hasLabel = showLabel && label.isNotEmpty;
    final textColor = isActive ? AppColors.primary : resolvedTextColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        padding: padding,
        constraints: BoxConstraints(
          minWidth: width ?? 0,
          minHeight: height ?? 0,
        ),
        decoration: BoxDecoration(
          color: resolvedBackgroundColor,
          border: Border.all(color: resolvedBorderColor),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                // Icon
                if (iconAsset != null) ...[
                  PrimaryImage(
                    src: iconAsset,
                    width: iconSize,
                    height: iconSize,
                    color: resolvedForegroundColor,
                  ),
                  if (hasLabel || showChevronDown) SizedBox(width: spacing),
                ] else if (icon != null) ...[
                  Icon(icon, size: iconSize, color: resolvedForegroundColor),
                  if (hasLabel || showChevronDown) SizedBox(width: spacing),
                ],

                // Label
                if (hasLabel)
                  Text(label, style: _getTextStyle(context, textColor)),
              ],
            ),

            // Chevron down (if enabled)
            if (showChevronDown) ...[
              SizedBox(width: spacing / 2),
              PrimaryImage(
                src: Assets.icons.general.arrowDown.path,
                width: iconSize,
                height: iconSize,
                color: resolvedForegroundColor,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (backgroundColor != null) return backgroundColor!;

    if (isOutlined) {
      return isActive ? AppColors.shadesPrimary10 : Colors.transparent;
    } else {
      return isActive ? AppColors.primary : AppColors.gray20;
    }
  }

  Color _getForegroundColor() {
    if (foregroundColor != null) return foregroundColor!;

    if (isActive) {
      return isOutlined ? AppColors.primary : AppColors.white;
    } else {
      return AppColors.gray70;
    }
  }

  Color _getTextColor() {
    if (foregroundColor != null) return foregroundColor!;

    if (isActive) {
      return isOutlined ? AppColors.primary : AppColors.white;
    } else {
      return AppColors.gray80;
    }
  }

  Color _getBorderColor() {
    if (borderColor != null) return borderColor!;

    if (isActive) {
      return isOutlined ? AppColors.primary : AppColors.primary;
    } else {
      return AppColors.gray20;
    }
  }

  TextStyle _getTextStyle(BuildContext context, Color color) {
    final typography = context.appTypography;
    // Use design-system label medium regular (12px) as base, then apply color.
    return typography.labelMediumSemibold.copyWith(
      color: color,
      fontSize: _fontSizeForSize(),
    );
  }

  double _fontSizeForSize() {
    switch (size) {
      case SkyActionChipSize.small:
        return 12;
      case SkyActionChipSize.medium:
        return 14;
      case SkyActionChipSize.large:
        return 16;
    }
  }

  double _borderRadiusForSize() {
    switch (size) {
      case SkyActionChipSize.small:
        return 18;
      case SkyActionChipSize.medium:
        return 22;
      case SkyActionChipSize.large:
        return 24;
    }
  }

  double _iconSizeForSize() {
    switch (size) {
      case SkyActionChipSize.small:
        return 16;
      case SkyActionChipSize.medium:
        return 20;
      case SkyActionChipSize.large:
        return 22;
    }
  }

  double _spacingForSize() {
    switch (size) {
      case SkyActionChipSize.small:
        return 8;
      case SkyActionChipSize.medium:
        return 10;
      case SkyActionChipSize.large:
        return 12;
    }
  }

  EdgeInsets _paddingForSize() {
    switch (size) {
      case SkyActionChipSize.small:
        return const EdgeInsets.fromLTRB(12, 8, 12, 8);
      case SkyActionChipSize.medium:
        return const EdgeInsets.fromLTRB(16, 10, 16, 10);
      case SkyActionChipSize.large:
        return const EdgeInsets.fromLTRB(18, 12, 18, 12);
    }
  }
}
