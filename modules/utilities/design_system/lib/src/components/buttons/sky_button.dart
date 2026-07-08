import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Shared button widget with multiple variants and sizes.
///
/// A reusable button component that supports primary, secondary, and
/// text button styles with configurable sizes, loading states, and
/// icon support.
class SkyButton extends StatelessWidget {
  /// Creates a primary button with filled background.
  SkyButton.primary({
    required this.text,
    required this.onPressed,
    super.key,
    this.prefix,
    this.suffix,
    this.loading = false,
    this.enabled = true,
    this.size = SkyButtonSize.default_,
    this.maxLines,
    this.mainAxisAlignment,
    EdgeInsets? padding,
    TextStyle? textStyle,
    double? width,
    Color? color,
    Color? backgroundColor,
    Color? textColor,
    this.child,
    this.shrinkToText = false,
    this.radius,
  }) : enabledBackgroundColor = color ?? backgroundColor ?? AppColors.primary,
       disabledBackgroundColor = AppColors.gray20,
       enabledTextColor = textColor ?? AppColors.white,
       disabledTextColor = AppColors.gray60,
       enabledIconColor = AppColors.white,
       disabledIconColor = AppColors.gray60,
       enabledBorderColor = null,
       disabledBorderColor = null,
       height = size.height,
       width = width ?? (shrinkToText ? null : double.infinity),
       padding = padding ?? size.padding,
       textStyle = textStyle ?? size.textStyle;

  /// Creates a secondary button with outlined style.
  SkyButton.secondary({
    required this.text,
    required this.onPressed,
    super.key,
    this.prefix,
    this.suffix,
    this.loading = false,
    this.enabled = true,
    this.size = SkyButtonSize.default_,
    this.maxLines,
    this.mainAxisAlignment,
    EdgeInsets? padding,
    TextStyle? textStyle,
    double? width,
    this.shrinkToText = false,
    this.radius,
    this.child,
    Color? color,
    Color? textColor,
    Color? borderColor,
  }) : enabledBackgroundColor = Colors.transparent,
       disabledBackgroundColor = AppColors.gray10,
       enabledTextColor = color ?? textColor ?? AppColors.primary,
       disabledTextColor = AppColors.gray60,
       enabledIconColor = AppColors.primary,
       disabledIconColor = AppColors.gray60,
       enabledBorderColor = color ?? borderColor ?? AppColors.primary,
       disabledBorderColor = AppColors.gray20,
       height = size.height,
       width = width ?? (shrinkToText ? null : double.infinity),
       padding = padding ?? size.padding,
       textStyle = textStyle ?? size.textStyle;

  /// Creates a text button with no background or border.
  SkyButton.text({
    required this.text,
    required this.onPressed,
    super.key,
    this.prefix,
    this.suffix,
    this.enabled = true,
    this.size = SkyButtonSize.default_,
    this.maxLines,
    this.mainAxisAlignment,
    TextStyle? textStyle,
    this.radius,
    this.child,
  }) : loading = false,
       enabledBackgroundColor = Colors.transparent,
       disabledBackgroundColor = Colors.transparent,
       enabledTextColor = textStyle?.color ?? AppColors.primary,
       disabledTextColor = AppColors.gray60,
       enabledIconColor = AppColors.primary,
       disabledIconColor = AppColors.gray60,
       height = null,
       width = null,
       enabledBorderColor = null,
       disabledBorderColor = null,
       padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
       textStyle = textStyle ?? size.textStyle,
       shrinkToText = true;

  /// Button text.
  final String text;

  /// Custom child widget to display instead of text.
  /// Mutually exclusive with [text].
  final Widget? child;

  /// Callback when button is pressed.
  final VoidCallback onPressed;

  /// Optional prefix widget (typically an icon).
  final Widget? prefix;

  /// Optional suffix widget (typically an icon).
  final Widget? suffix;

  /// Whether the button is in loading state.
  final bool loading;

  /// Whether the button is enabled.
  final bool enabled;

  /// Button height.
  final double? height;

  /// Button width. If null, button will size to content.
  final double? width;

  /// Text style for the button.
  final TextStyle textStyle;

  /// Padding inside the button.
  final EdgeInsets padding;

  /// Background color when enabled.
  final Color enabledBackgroundColor;

  /// Background color when disabled.
  final Color disabledBackgroundColor;

  /// Text color when enabled.
  final Color enabledTextColor;

  /// Text color when disabled.
  final Color disabledTextColor;

  /// Icon color when enabled.
  final Color enabledIconColor;

  /// Icon color when disabled.
  final Color disabledIconColor;

  /// Border color when enabled.
  final Color? enabledBorderColor;

  /// Border color when disabled.
  final Color? disabledBorderColor;

  /// Button size configuration.
  final SkyButtonSize size;

  /// Maximum number of lines for text.
  final int? maxLines;

  /// Main axis alignment for the row containing text and icons.
  final MainAxisAlignment? mainAxisAlignment;

  /// Whether the button should shrink to fit text content.
  final bool shrinkToText;

  final double? radius;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextButton(
        onPressed: enabled
            ? loading
                  ? () {}
                  : onPressed
            : null,
        style: TextButton.styleFrom(
          padding: padding,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: const Size(24, 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius ?? size.borderRadius)),
            side: (enabledBorderColor != null && disabledBorderColor != null)
                ? BorderSide(
                    color: enabled ? enabledBorderColor! : disabledBorderColor!,
                  )
                : BorderSide.none,
          ),
          backgroundColor: enabledBackgroundColor,
          disabledBackgroundColor: disabledBackgroundColor,
          foregroundColor: enabledTextColor,
          disabledForegroundColor: disabledTextColor,
        ),
        child: loading
            ? SizedBox.square(
                dimension: 16,
                child: PlatformLoadingIndicator(color: enabledTextColor),
              )
            : child ??
                  Row(
                    mainAxisAlignment:
                        mainAxisAlignment ??
                        (suffix == null
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.spaceBetween),
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 4,
                          children: [
                            if (prefix != null) prefix!,
                            Flexible(
                              child: Text(
                                text,
                                style: textStyle.color != null
                                    ? textStyle
                                    : textStyle.copyWith(
                                        color: enabled
                                            ? enabledTextColor
                                            : disabledTextColor,
                                      ),
                                maxLines: maxLines,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (suffix != null) suffix!,
                    ],
                  ),
      ),
    );
  }
}

/// Size configurations for SkyButton.
enum SkyButtonSize {
  /// Large button - 44px height, 24px icon, 12px border radius.
  large(
    height: 48,
    iconSize: 24,
    borderRadius: 8,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),

  /// Default button - 40px height, 20px icon, 8px border radius.
  default_(
    height: 40,
    iconSize: 20,
    borderRadius: 8,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  ),

  /// Small button - 32px height, 16px icon, 8px border radius.
  small(
    height: 32,
    iconSize: 16,
    borderRadius: 8,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  );

  const SkyButtonSize({
    required this.height,
    required this.iconSize,
    required this.borderRadius,
    required this.padding,
  });

  /// Height of the button.
  final double height;

  /// Size of icons in the button.
  final double iconSize;

  /// Border radius of the button.
  final double borderRadius;

  /// Padding inside the button.
  final EdgeInsets padding;

  /// Text style for the button text based on size.
  TextStyle get textStyle {
    return switch (this) {
      SkyButtonSize.large => AppTypography.bodyMediumSemibold,
      SkyButtonSize.default_ => AppTypography.bodyMediumSemibold,
      SkyButtonSize.small => AppTypography.bodyMediumSemibold,
    };
  }
}
