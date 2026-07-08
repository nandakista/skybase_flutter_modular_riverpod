import 'package:profile_module/src/pages/profile/profile_screen.dart';
import 'package:profile_module/src/router/profile_route_paths.dart';
import 'package:third_parties/routing.dart';

/// Router configuration for profile module.
///
/// Provides route definitions for the profile feature.
class ProfileRouter {
  ProfileRouter._();

  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: ProfileRoutePaths.profile,
        name: ProfileRoutePaths.profileName,
        builder: (context, state) => const ProfileScreen(),
      ),
    ];
  }
}
