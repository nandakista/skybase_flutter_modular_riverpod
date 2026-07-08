import 'package:design_system/design_system.dart';

/// Model class representing a bottom navigation item.
///
/// Contains all necessary information to render a navigation item
/// in the bottom navigation bar.
class BottomNavigationItem {
  /// Creates a new instance of [BottomNavigationItem].
  const BottomNavigationItem({
    required this.outlineIconPath,
    required this.solidIconPath,
    required this.menu,
    required this.route,
  });

  /// Path to the outline (inactive) icon asset.
  final String outlineIconPath;

  /// Path to the solid (active) icon asset.
  final String solidIconPath;

  /// Label text to display below the icon.
  final BottomNavigationBarMenu menu;

  /// Route path to navigate to when tapped.
  final String route;
}
