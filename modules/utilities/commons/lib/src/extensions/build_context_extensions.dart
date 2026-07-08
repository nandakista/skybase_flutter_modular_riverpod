import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext {
  T localeBuilder<T>({
    required T en,
    required T id,
  }) {
    String locale = Localizations.localeOf(this).languageCode;
    if (locale == 'en') {
      return en;
    } else {
      return id;
    }
  }

  bool get isDarkMode {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark;
  }

  void postFrameMounted(VoidCallback callback, {Duration? delay}) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (delay != null) await Future.delayed(delay);
      if (!mounted) return;
      callback();
    });
  }

  /// Get theme data.
  ThemeData get theme => Theme.of(this);

  /// Get text theme.
  TextTheme get textTheme => theme.textTheme;

  /// Get color scheme.
  ColorScheme get colorScheme => theme.colorScheme;

  /// Get screen size.
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Get screen width.
  double get screenWidth => screenSize.width;

  /// Get screen height.
  double get screenHeight => screenSize.height;

  /// Get screen padding.
  EdgeInsets get paddingOf => MediaQuery.paddingOf(this);

  /// Check if device is in landscape mode.
  bool get isLandscape => MediaQuery.orientationOf(this) == Orientation.landscape;

  /// Check if device is in portrait mode.
  bool get isPortrait => MediaQuery.orientationOf(this) == Orientation.portrait;

  /// Get safe area padding.
  EdgeInsets get safeAreaPadding => MediaQuery.paddingOf(this);

  /// Get safe area padding.
  EdgeInsets get viewPadding =>MediaQuery.viewPaddingOf(this);

  /// Get safe area insets.
  EdgeInsets get viewInsets =>MediaQuery.viewInsetsOf(this);

  /// Check if can navigate back.
  bool get canPop => Navigator.of(this).canPop();

  /// Pop until route name.
  void popUntil(String routeName) {
    Navigator.of(this).popUntil((route) => route.settings.name == routeName);
  }
}
