import 'package:design_system/design_system.dart';
import 'package:design_system/src/locale/translations/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';
import 'package:third_parties/ui.dart';

/// Custom floating action button location that stays fixed regardless of snackbar.
/// This prevents the FAB from moving when snackbar appears.
class FixedCenterDockedFabLocation extends FloatingActionButtonLocation {
  const FixedCenterDockedFabLocation();

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final fabX =
        (scaffoldGeometry.scaffoldSize.width -
            scaffoldGeometry.floatingActionButtonSize.width) /
        2.0;

    final fabCenterY = scaffoldGeometry.contentBottom;

    final fabY =
        fabCenterY - (scaffoldGeometry.floatingActionButtonSize.height / 2);

    return Offset(fabX, fabY);
  }
}

enum BottomNavigationBarMenu { home, notification, offline, profile }

extension BottomNavigationBarMenuExtension on BottomNavigationBarMenu {
  String label(Translations translations) => switch (this) {
    BottomNavigationBarMenu.home => translations.bottomMenu.home,
    BottomNavigationBarMenu.notification =>
      translations.bottomMenu.notification,
    BottomNavigationBarMenu.offline => translations.bottomMenu.offline,
    BottomNavigationBarMenu.profile => translations.bottomMenu.profile,
  };
}

class SkyBottomNavBar extends ConsumerWidget {
  const SkyBottomNavBar({
    required this.currentLocation,
    required this.items,
    this.centerLabel,
    this.centerRoute,
    this.enabledCenterNavigation = false,
    this.badgeCount = 0,
    this.isBadgeVisible = false,
    this.onTap,
    super.key,
  }) : assert(items.length == 4, 'Must provide exactly 4 navigation items');

  final String currentLocation;
  final List<BottomNavigationItem> items;
  final String? centerLabel;
  final String? centerRoute;
  final bool enabledCenterNavigation;
  final int badgeCount;
  final bool isBadgeVisible;
  final void Function(int index)? onTap;

  static const Color _primaryColor = Color(0xFF122E7A);
  static const Color _grayColor = Color(0xFF6D6D6D);
  static const Color _whiteColor = Colors.white;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    return Container(
      decoration: const BoxDecoration(
        color: _whiteColor,
        border: Border(
          top: BorderSide(color: Color(0xFFEEEEEE)), // Fixed 1px
        ),
      ),
      child: BottomAppBar(
        color: Colors.transparent,
        elevation: 0,
        height: 70,
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _buildNavItem(context, 0, items[0], locale.translations),
              ),
              Expanded(
                child: _buildNavItem(context, 1, items[1], locale.translations),
              ),
              if (enabledCenterNavigation)
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          centerLabel ?? '',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                fontSize: 12,
                                fontWeight: currentLocation == centerRoute
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: currentLocation == centerRoute
                                    ? _primaryColor
                                    : _grayColor,
                                height: 1.5,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              // Last 2 items
              Expanded(
                child: _buildNavItem(context, 2, items[2], locale.translations),
              ),
              Expanded(
                child: _buildNavItem(context, 3, items[3], locale.translations),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    int index,
    BottomNavigationItem item,
    Translations translations,
  ) {
    final isActive = currentLocation == item.route;
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!(index);
        } else {
          context.go(item.route);
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Badge.count(
            count: badgeCount,
            isLabelVisible: isBadgeVisible && index == 2,
            maxCount: 99,
            largeSize: 12,
            smallSize: 4,
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                isActive ? _primaryColor : _grayColor,
                BlendMode.srcIn,
              ),
              child: SvgPicture.asset(
                package: 'resources',
                isActive ? item.solidIconPath : item.outlineIconPath,
                width: 20,
                height: 20,
              ),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: Text(
              item.menu.label(translations),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? _primaryColor : _grayColor,
                height: 1.5,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildFAB(BuildContext context, String route) {
    return SizedBox(
      width: 54,
      height: 54,
      child: FloatingActionButton(
        onPressed: () => context.push(route),
        backgroundColor: _primaryColor,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.settings, color: _whiteColor, size: 24),
      ),
    );
  }
}
