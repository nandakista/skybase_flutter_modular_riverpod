import 'package:app/core/auth/auth_event_bus.dart';
import 'package:app/core/auth/auth_service.dart';
import 'package:app_routes/app_routes.dart';
import 'package:auth_module/auth_module.dart';
import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/third_parties.dart';

part 'logout_notifier.g.dart';

///
/// Note: Navigation to login page is handled by the Router via auth state listening.
/// Uses keepAlive to prevent disposal during logout process.
///
@Riverpod(keepAlive: true)
Future<void> logout(Ref ref) async {
  try {
    final authStateAsync = ref.read(authServiceProvider);
    final isAuthenticated = await authStateAsync.isAuthenticated();
    if (!isAuthenticated) return;

    /// Call logout API to invalidate session on server
    /// Even if this fails, we'll still clear local tokens

    final authService = ref.read(authServiceProvider);
    await authService.clearTokensAndVerify();

    try {
      final appStorageService = ref.read(appStorageServiceProvider);
      await appStorageService.clearAll();

      AppLogger.info('[LogoutController] App storage cleared');
    } catch (e, stackTrace) {
      AppLogger.warning(
        '[LogoutController] Failed to clear app storage (non-critical): $e',
        e,
        stackTrace,
      );
    }

    ref.invalidate(authServiceProvider);
    await ref.read(authStateProvider.future);
    AuthEventBus.instance.emitLoggedOut(message: 'User initiated logout');

    final navigator = AppRouter.rootNavigatorKey.currentState;
    if (navigator == null || !navigator.context.mounted) {
      return;
    }
    final context = navigator.context;
    context.go(AuthRoutePaths.login);
    AppLogger.info('[LogoutController] Logout completed successfully');
  } catch (e, stackTrace) {
    AppLogger.warning(
      '[LogoutController] Logout error (non-critical): $e',
      e,
      stackTrace,
    );
    ref.invalidate(authServiceProvider);
  }
}
