import 'package:app/core/auth/auth_service.dart';
import 'package:app_routes/providers/badge_count_controller.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:auth_module/auth_module.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:home_module/home_module.dart';
import 'package:profile_module/profile_module.dart';
import 'package:notification_module/notification_module.dart';
import 'package:offline_module/offline_module.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter? currentRouter;

  static _AuthNotifier? _authNotifier;
  static GlobalKey<NavigatorState> get rootNavigatorKey => _rootNavigatorKey;

  static GoRouter createRouter(WidgetRef ref, AsyncValue<bool> authStateAsync) {
    _authNotifier ??= _AuthNotifier(ref);

    final router = GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: AuthRoutePaths.splash,
      redirect: (context, state) => _handleRedirect(ref, state),
      refreshListenable: _authNotifier,
      routes: [
        ...AuthRouter.routes(),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            final navigationItems = [
              BottomNavigationItem(
                outlineIconPath: Assets.icons.outline.home.path,
                solidIconPath: Assets.icons.solid.home.path,
                menu: BottomNavigationBarMenu.home,
                route: HomeRoutePaths.home,
              ),
              BottomNavigationItem(
                outlineIconPath: Assets.icons.outline.notification.path,
                solidIconPath: Assets.icons.solid.notification.path,
                menu: BottomNavigationBarMenu.notification,
                route: NotificationModuleRoutePaths.main,
              ),
              BottomNavigationItem(
                outlineIconPath: Assets.icons.outline.wifi.path,
                solidIconPath: Assets.icons.solid.wifi.path,
                menu: BottomNavigationBarMenu.offline,
                route: OfflineModuleRoutePaths.main,
              ),
              BottomNavigationItem(
                outlineIconPath: Assets.icons.outline.person.path,
                solidIconPath: Assets.icons.solid.person.path,
                menu: BottomNavigationBarMenu.profile,
                route: ProfileRoutePaths.profile,
              ),
            ];

            return Consumer(
              builder: (context, ref, child) {
                final badgeCount = ref.watch(badgeCountProvider);
                return Scaffold(
                  body: navigationShell,
                  bottomNavigationBar: SkyBottomNavBar(
                    items: navigationItems,
                    badgeCount: badgeCount,
                    isBadgeVisible: badgeCount > 0,
                    currentLocation: state.uri.path,
                    onTap: (index) {
                      navigationShell.goBranch(
                        index,
                        initialLocation: index == navigationShell.currentIndex,
                      );
                    },
                  ),
                );
              },
            );
          },
          branches: [
            StatefulShellBranch(routes: HomeRouter.routes()),
            StatefulShellBranch(routes: NotificationModuleRouter.routes()),
            StatefulShellBranch(routes: OfflineModuleRouter.routes()),
            StatefulShellBranch(routes: ProfileRouter.routes()),
          ],
        ),
      ],
      onException: (context, state, exception) {
        AppLogger.error(
          'Navigation error: ${state.uri}',
          exception,
          StackTrace.current,
        );
      },
    );

    // Store router instance for logout navigation
    currentRouter = router;
    return router;
  }

  /// Handle redirect logic based on authentication state.
  static String? _handleRedirect(WidgetRef ref, GoRouterState state) {
    final currentAuthState = ref.read(authStateProvider);
    final currentPath = state.uri.path;

    AppLogger.debug(
      '[AppRouter] Redirect check - path: $currentPath, '
      'authState isAuthenticated: ${currentAuthState.value}',
    );

    if (currentPath == AuthRoutePaths.splash) {
      return null;
    }

    return currentAuthState.when(
      loading: () => AuthRoutePaths.splash,
      error: (error, stackTrace) {
        AppLogger.error('Auth state error', error, stackTrace);
        return AuthRoutePaths.login;
      },
      data: (isAuthenticated) {
        // If authenticated and trying to access login, redirect to home
        if (isAuthenticated && currentPath == AuthRoutePaths.login) {
          return HomeRoutePaths.home;
        }

        // If not authenticated and trying to access protected route, redirect to login
        // Allow access to onboarding, and register (including success) for unauthenticated users (part of auth flow)
        if (!isAuthenticated &&
            currentPath != AuthRoutePaths.login &&
            currentPath != AuthRoutePaths.splash &&
            currentPath != AuthRoutePaths.onboarding &&
            currentPath != AuthRoutePaths.otp) {
          return AuthRoutePaths.login;
        }

        return null;
      },
    );
  }
}

/// Listenable that notifies router to refresh when auth state changes
class _AuthNotifier extends ChangeNotifier {
  final WidgetRef _ref;

  _AuthNotifier(this._ref) {
    _ref.listen<AsyncValue<bool>>(authStateProvider, (previous, next) {
      // Only notify if the authentication status actually changed
      // to avoid infinite redirection loops or unnecessary refreshes.
      if (previous?.value != next.value) {
        notifyListeners();
      }
    });
  }
}
