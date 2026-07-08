import 'package:auth_module/src/pages/otp/otp_page.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/routing.dart';

import '../pages/login/login_page.dart';
import '../pages/onboarding/onboarding_page.dart';
import '../pages/splash/splash_page.dart';
import 'auth_route_paths.dart';

class AuthRouter {
  AuthRouter._();

  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: AuthRoutePaths.splash,
        name: AuthRoutePaths.splashName,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AuthRoutePaths.login,
        name: AuthRoutePaths.loginName,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AuthRoutePaths.onboarding,
        name: AuthRoutePaths.onboardingName,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AuthRoutePaths.otp,
        name: AuthRoutePaths.otpName,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return OtpPage(
            userId: extra?['userId'] as String? ?? '',
            username: extra?['username'] as String? ?? '',
            otpSendType: extra?['otpSendType'] as OtpSendType? ?? OtpSendType.email,
            flowType: extra?['flowType'] as OtpFlowType? ?? OtpFlowType.login,
          );
        },
      ),
    ];
  }
}
