import 'package:app/core/auth/auth_service.dart';
import 'package:app/core/global_providers/logout/logout_notifier.dart';
import 'package:auth_module/auth_module.dart';
import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:home_module/home_module.dart';
import 'package:third_parties/third_parties.dart';

/// Splash screen that checks authentication state and redirects accordingly.
///
/// Best Practice Implementation:
/// 1. Preserve native splash screen during initialization
/// 2. Check authentication state asynchronously
/// 3. Navigate to appropriate screen based on auth state
/// 4. Remove native splash after navigation on each destination page (Home & Login)
/// This ensures:
/// - Smooth transition from native splash to app
/// - No flash of white screen
/// - Proper auth state handling before navigation
class SplashPage extends HookConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStateAsync = ref.watch(authStateProvider);

    // Use ref to track if navigation has already happened
    // This prevents multiple navigation attempts when authStateAsync changes
    final hasNavigatedRef = useRef<bool>(false);

    AppLogger.debug(
      '[SplashScreen] Building - authState: ${authStateAsync.runtimeType}, '
      'hasValue: ${authStateAsync.hasValue}, '
      'hasError: ${authStateAsync.hasError}, '
      'hasNavigated: ${hasNavigatedRef.value}',
    );

    // Check auth and redirect when state is available
    // Only depend on whether we have a value, not the entire async value
    // This prevents re-running when the async value object changes
    final hasValue = authStateAsync.hasValue;

    useEffect(() {
      if (hasNavigatedRef.value) {
        AppLogger.debug('[SplashScreen] Already navigated, skipping useEffect');
        return null;
      }

      // Double-check if we've already navigated (race condition protection)
      Future<void> checkAuthAndRedirect() async {
        if (hasNavigatedRef.value) return;

        try {
          bool isAuthenticated = false;
          if (authStateAsync.hasValue) {
            isAuthenticated = authStateAsync.value ?? false;
          } else {
            isAuthenticated = await ref.read(authStateProvider.future) ?? false;
          }

          // Check again after waiting (in case navigation happened during wait)
          if (hasNavigatedRef.value || !context.mounted) return;
          hasNavigatedRef.value = true;
          if (!context.mounted) return;

          final shouldShowOnboarding = ref.read(shouldShowOnboardingProvider);
          AppLogger.debug(
            '[SplashScreen] Onboarding check - shouldShow: $shouldShowOnboarding',
          );

          String targetPath;
          if (shouldShowOnboarding) {
            ref.invalidate(logoutProvider);
            await ref.read(logoutProvider.future);
            targetPath = AuthRoutePaths.onboarding;
          } else if (isAuthenticated) {
            targetPath = HomeRoutePaths.home;
          } else {
            targetPath = AuthRoutePaths.login;
          }

          AppLogger.debug('[SplashScreen] Navigating to: $targetPath');
          // Use go() which replaces the current route
          if (context.mounted) {
            context.go(targetPath);
          }
        } catch (e, stackTrace) {
          AppLogger.error(
            '[SplashScreen] Error during auth check - redirecting to login',
            e,
            stackTrace,
          );

          // Only navigate if we haven't already
          if (!hasNavigatedRef.value && context.mounted) {
            hasNavigatedRef.value = true;
            if (context.mounted) {
              AppLogger.debug('[SplashScreen] Navigating to login after error');
              final router = GoRouter.of(context);
              router.go(AuthRoutePaths.login);
              AppLogger.debug(
                '[SplashScreen] Navigation to login after error completed',
              );
            }
          }
        }
      }

      // Wait for first frame, then check auth and redirect
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppLogger.debug('[SplashScreen] PostFrameCallback triggered');
        checkAuthAndRedirect();
      });

      return () {
        AppLogger.debug('[SplashScreen] Cleanup');
      };
    }, [hasValue]);

    // If we've already navigated, return empty widget to avoid blocking the new screen
    if (hasNavigatedRef.value) {
      AppLogger.debug(
        '[SplashScreen] Already navigated - returning empty widget',
      );
      return const SizedBox.shrink();
    }


    // This widget is only shown briefly while checking auth
    // The native splash screen (flutter_native_splash) is preserved
    // during this time. We show a white background to match the native splash
    return const Scaffold(
      backgroundColor: Colors.white,
      body: PlatformLoadingIndicator(),
    );
  }
}
