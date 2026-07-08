import 'package:resources/resources.dart';
import 'package:design_system/src/locale/translations/strings.g.dart';
import 'package:design_system/src/theme/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/ui.dart';

/// Connection status banner types for different connectivity states.
enum SkyConnectionBannerState {
  /// Banner is hidden/not shown
  hidden,

  /// Device is connected to internet
  connected,

  /// Device is disconnected from internet
  disconnected,

  forceOffline,
}

/// Connection status banner component for displaying connectivity notifications.
///
/// A banner component that displays connection status with appropriate
/// icons, colors, and messages. Automatically shows/hides based on connectivity
/// changes and can be manually dismissed by users.
///
/// Example:
/// ```dart
/// SkyConnectionStatusBanner(
///   state: SkyConnectionBannerState.connected,
///   locale: AppLocale.en,
///   onClose: () => setState(
///     () => bannerState = SkyConnectionBannerState.hidden,
///   ),
/// )
/// ```
///
class SkyConnectionStatusBanner extends StatelessWidget {
  const SkyConnectionStatusBanner({
    required this.state,
    required this.onClose,
    required this.locale,
    this.message,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.iconSize = 24,
    this.animationDuration = const Duration(milliseconds: 300),
    super.key,
  });

  final SkyConnectionBannerState state;
  final VoidCallback onClose;
  final AppLocale locale;
  final String? message;
  final EdgeInsets padding;
  final double iconSize;
  final Duration animationDuration;

  @override
  Widget build(BuildContext context) {
    if (state == SkyConnectionBannerState.hidden) {
      return const SizedBox.shrink();
    }

    final style = _ConnectionBannerStyle.fromState(state, context, locale);

    return AnimatedContainer(
      duration: animationDuration,
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: style.backgroundColor,
        border: Border.all(color: style.borderColor),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            style.iconAsset,
            package: 'resources',
            width: iconSize,
            height: iconSize,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message ?? style.message,
              style: context.appTypography.bodyMediumRegular.copyWith(
                fontSize: 12,
                height: 18 / 12, // 18px line height / 12px font size
                color: context.appColors.textColor90,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectionBannerStyle {
  const _ConnectionBannerStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.iconAsset,
    required this.message,
  });

  factory _ConnectionBannerStyle.fromState(
    SkyConnectionBannerState state,
    BuildContext context,
    AppLocale locale,
  ) {
    switch (state) {
      case SkyConnectionBannerState.connected:
        return _ConnectionBannerStyle(
          backgroundColor: context.appColors.successSurface,
          borderColor: context.appColors.success,
          iconAsset: Assets.icons.general.wifi.path,
          message: locale.translations.connectionBanner.connected,
        );
      case SkyConnectionBannerState.disconnected:
        return _ConnectionBannerStyle(
          backgroundColor: context.appColors.neutral20,
          borderColor: context.appColors.gray20,
          iconAsset: Assets.icons.general.wifiOff.path,
          message: locale.translations.connectionBanner.disconnected,
        );
      case SkyConnectionBannerState.hidden:
        // This should never be reached due to early return in build method
        return const _ConnectionBannerStyle(
          backgroundColor: Colors.transparent,
          borderColor: Colors.transparent,
          iconAsset: '',
          message: '',
        );
      case SkyConnectionBannerState.forceOffline:
        return _ConnectionBannerStyle(
          backgroundColor: context.appColors.neutral20,
          borderColor: context.appColors.gray20,
          iconAsset: Assets.icons.general.wifiOff.path,
          message: locale.translations.connectionBanner.offlineMode,
        );
    }
  }

  final Color backgroundColor;
  final Color borderColor;
  final String iconAsset;
  final String message;
}
