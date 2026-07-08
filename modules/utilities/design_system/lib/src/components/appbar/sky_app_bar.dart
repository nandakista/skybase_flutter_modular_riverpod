import 'package:design_system/design_system.dart';
import 'package:resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:commons/commons.dart';

/// Standard AppBar component for the application.
///
/// Extends Material 3 AppBar with consistent styling based on Figma design
/// system. Provides a reusable AppBar with:
/// - Left-aligned title with bold, 16px font
/// - White background with gray divider
/// - No elevation or color changes on scroll
/// - Consistent styling across the app
/// - Custom back button using arrow-back.svg icon when navigating inward
/// - Built-in scheduler monitor icon (shows when tasks are pending)
/// - Optional "last updated" timestamp display (for offline support)
///
/// Example:
/// ```dart
/// SkyAppBar(
///   title: 'My Screen',
/// )
/// ```
///
/// With actions:
/// ```dart
/// SkyAppBar(
///   title: 'My Screen',
///   actions: [
///     IconButton(
///       icon: Icon(Icons.search),
///       onPressed: () {},
///     ),
///   ],
/// )
/// ```
///
/// With last updated timestamp:
/// ```dart
/// SkyAppBar(
///   title: 'My Screen',
///   lastUpdatedAt: DateTime.now(),
///   locale: 'id',
/// )
/// ```
class SkyAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Creates a new instance of [SkyAppBar].
  const SkyAppBar({
    required this.title,
    this.titleColor,
    this.subtitle,
    this.subtitleColor,
    this.subtitleFontSize = 10,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.showTitleChevron = false,
    this.onTitleTap,
    this.centerTitle = false,
    this.horizontalPadding = 0,
    this.onSchedulerMonitorClosed,
    this.lastUpdatedAt,
    this.locale = 'id',
    this.showTitle = true,
    this.showDivider = false,
    this.bottom,
    this.backgroundColor,
    this.height,
    super.key,
  });

  /// Locale code for formatting the last updated timestamp.
  /// Defaults to 'id' (Indonesian). Use 'en' for English.
  final String locale;

  /// Whether to show the title.
  final bool showTitle;

  /// Whether to show the bottom divider.
  final bool showDivider;

  final PreferredSizeWidget? bottom;

  /// Title text to display in the AppBar
  final String title;

  final Color? titleColor;

  final String? subtitle;

  final Color? subtitleColor;

  final double subtitleFontSize;

  /// Optional list of widgets to display after the title
  final List<Widget>? actions;

  /// Optional leading widget (defaults to back button if
  /// [automaticallyImplyLeading] is true)
  final Widget? leading;

  /// Whether to automatically show a back button
  final bool automaticallyImplyLeading;

  /// Whether to show a chevron beside the title (e.g., for dropdown)
  final bool showTitleChevron;

  /// Optional tap handler when title (with chevron) is tapped.
  final VoidCallback? onTitleTap;

  /// Whether to center the title. Set to false for left-aligned title.
  final bool centerTitle;

  /// Horizontal padding for title/actions to align with page gutters.
  /// Horizontal padding for title/actions to align with page gutters.
  final double horizontalPadding;

  /// Callback when the scheduler monitor page is closed.
  /// Use this to refresh data on the current screen after a potential sync.
  final VoidCallback? onSchedulerMonitorClosed;

  /// Optional timestamp to display "last updated" information below the title.
  /// When provided, shows formatted timestamp like "Diperbarui: 25 Des 2025 09:00"
  /// or "Last updated: Dec 25, 2025 09:00 AM" based on locale.
  final DateTime? lastUpdatedAt;

  final Color? backgroundColor;

  final double? height;

  // Design tokens
  static const double _titleFontSize = 16;
  static const double _dividerHeight = 1;

  @override
  Widget build(BuildContext context) {
    // 1. Build the main title widget (with optional chevron)
    Widget titleContent = showTitleChevron
        ? InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTitleTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: context.appTypography.bodyLargeBold.copyWith(
                    fontSize: _titleFontSize,
                    color: titleColor ?? context.appColors.textColor90,
                  ),
                ),
                const SizedBox(width: 6),
                PrimaryImage(
                  src: Assets.icons.general.arrowDown.path,
                  width: 16,
                  height: 16,
                  color: AppColors.gray70,
                ),
              ],
            ),
          )
        : Text(
            title,
            style: context.appTypography.bodyLargeBold.copyWith(
              fontSize: _titleFontSize,
              color: titleColor ?? context.appColors.textColor90,
            ),
          );

    // 2. If lastUpdatedAt is present, wrap title in a Column with the timestamp
    if (lastUpdatedAt != null || subtitle != null) {
      titleContent = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: centerTitle
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          titleContent,
          const SizedBox(height: 2), // Small gap between title and subtitle
          Text(
            subtitle ?? LastUpdatedHelper.formatLastUpdated(
              timestamp: lastUpdatedAt,
              locale: locale,
            ),
            style: context.appTypography.labelMediumRegular.copyWith(
              color: subtitleColor ?? context.appColors.gray70,
              fontSize: subtitleFontSize, // Explicitly set smaller font size causing overflow
              height: 1.2,
            ),
          ),
        ],
      );
    }

    // Build final actions list with scheduler monitor icon
    final finalActions = <Widget>[];

    // Add user-provided actions first
    if (actions != null) {
      finalActions.addAll(actions!);
    }

    finalActions.add(const SizedBox(width: 20));

    return AppBar(
      title: showTitle ? titleContent : null,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading:
          leading ??
          (automaticallyImplyLeading && Navigator.canPop(context)
              ? IconButton(
                  icon: PrimaryImage(
                    src: Assets.icons.general.arrowBack.path,
                    width: 24,
                    height: 24,
                    color: AppColors.gray70,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                )
              : null),
      actions: finalActions.isEmpty ? null : finalActions,
      titleSpacing: horizontalPadding,
      // Divider at the bottom
      bottom: showDivider
          ? PreferredSize(
              preferredSize: const Size.fromHeight(_dividerHeight),
              child: Container(
                height: _dividerHeight,
                color: AppColors.gray20,
                width: double.infinity,
              ),
            )
          : bottom,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(height ?? (kToolbarHeight + (showDivider ? _dividerHeight : 0)));
}
