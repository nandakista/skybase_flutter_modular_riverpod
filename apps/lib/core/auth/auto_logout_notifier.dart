import 'dart:async';

import 'package:app/l10n/strings.g.dart';
import 'package:app_routes/app_routes.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

import 'auth_event_bus.dart';
import 'auth_service.dart';
import '../global_providers/logout/logout_notifier.dart';

part 'auto_logout_notifier.g.dart';

/// Notifier for handling automatic logout when session expires.
///
/// This notifier listens to [AuthEventBus] events and handles the auto logout
/// flow when a 401 Unauthorized or session expired event is received.
///
/// **Features**:
/// - Listens to `AuthEventType.loggedOut` and `AuthEventType.sessionExpired`
/// - Debounces multiple simultaneous 401 errors (shows dialog only once)
/// - Shows non-dismissible session expired dialog
/// - Executes logout flow after user acknowledges
/// - Comprehensive logging for debugging
///
/// **Flow**:
/// 1. API returns 401 → AuthInterceptor emits event
/// 2. Notifier receives event
/// 3. Check if already processing logout (debouncing)
/// 4. Show session expired dialog (non-dismissible)
/// 5. User presses OK
/// 6. Execute logout (clear tokens, invalidate providers)
/// 7. Router auto-redirects to login (via auth state change)
///
/// **Usage**:
/// In `app.dart`, initialize the notifier on app startup:
/// ```dart
/// useEffect(() {
///   ref.read(autoLogoutProvider);
///   return null;
/// }, []);
/// ```
@Riverpod(keepAlive: true)
class AutoLogoutNotifier extends _$AutoLogoutNotifier {
  final String _tag = '[AutoLogoutNotifier]';

  StreamSubscription<AuthEvent>? _eventSubscription;
  bool _isLoggingOut = false;

  @override
  void build() {
    AppLogger.info('$_tag Initializing auto logout notifier');
    _listenToAuthEvents();
    ref.onDispose(() {
      AppLogger.info('$_tag Disposing auto logout notifier');
      _eventSubscription?.cancel();
      _eventSubscription = null;
      _isLoggingOut = false;
    });
  }

  void _listenToAuthEvents() {
    _eventSubscription = AuthEventBus.instance.events.listen((event) {
      AppLogger.debug(
        '$_tag Received auth event: ${event.type.name}\n'
            'Message: ${event.message}\n'
            'Data: ${event.data}\n'
            'Timestamp: ${event.timestamp}',
      );

      (switch (event.type) {
         AuthEventType.loggedOut => AppLogger.info(event),
         AuthEventType.sessionExpired=> _handleAutoLogout(event),
      });
    });

    AppLogger.info('$_tag Started listening to auth events');
  }

  /// Handle auto logout when session expires or unauthorized.
  ///
  /// **Debouncing**: If already processing logout, skip this event to prevent
  /// multiple dialogs from showing when multiple API calls fail simultaneously.
  ///
  /// **Flow**:
  /// 1. Check if already logging out (debounce)
  /// 2. Check if already logged out (skip if not authenticated)
  /// 3. Show non-dismissible session expired dialog
  /// 4. Execute logout after user acknowledges
  /// 5. Router will auto-redirect to login page
  Future<void> _handleAutoLogout(AuthEvent event) async {
    if (_isLoggingOut) return;
    final isAuthenticated = ref.read(isAuthenticatedProvider);
    if (!isAuthenticated) return;
    _isLoggingOut = true;

    try {
      final navigator = AppRouter.rootNavigatorKey.currentState;
      if (navigator == null || !navigator.context.mounted) {
        _isLoggingOut = false;
        return;
      }

      AppLogger.info(
        '$_tag Showing session expired dialog\n'
        'Event: ${event.type.name}\n'
        'Message: ${event.message}',
      );

      // ========== SHOW DIALOG: Non-dismissible session expired dialog ==========
      final context = navigator.context;
      await SkyInfoDialog.show(
        context: context,
        title: context.t.auth.sessionExpired.title,
        message: context.t.auth.sessionExpired.message,
        buttonText: context.t.auth.sessionExpired.button,
        isDismissible: false, // User must press OK
        showCloseButton: false, // No X button
        icon: Icon(
          Icons.warning_amber_rounded,
          size: 48,
          color: context.appColors.warning,
        ),
      );
      // ========== LOGOUT: Clear tokens and invalidate providers ==========
      await ref.read(logoutProvider.future);
    } catch (e, stackTrace) {
      // Log error but continue - logout should always succeed
      AppLogger.error(
        '$_tag Error during auto logout (non-critical)',
        e,
        stackTrace,
      );

      // Still try to execute logout even if dialog failed
      try {
        await ref.read(logoutProvider.future);
      } catch (logoutError) {
        AppLogger.error(
          '$_tag Failed to execute logout after error',
          logoutError,
        );
      }
    } finally {
      _isLoggingOut = false;
      AppLogger.debug('$_tag Reset logout flag');
    }
  }

  /// Check if currently processing an auto logout.
  ///
  /// Useful for debugging and preventing duplicate operations.
  bool get isLoggingOut => _isLoggingOut;
}
