import 'package:flutter/material.dart';
import 'package:third_parties/routing.dart';

import '../pages/home_page.dart';
import 'home_route_paths.dart';

class HomeRouter {
  HomeRouter._();

  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: HomeRoutePaths.home,
        name: HomeRoutePaths.homeName,
        builder: (context, state) => const HomePage(),
      ),
    ];
  }

  /// Push replacement
  static void goToHome(BuildContext context) {
    context.go(HomeRoutePaths.home);
  }

  static void pushHome(BuildContext context) {
    context.push(HomeRoutePaths.home);
  }
}
