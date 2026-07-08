import 'package:offline_module/src/pages/offline_data/offline_data_page.dart';
import 'package:offline_module/src/router/offline_module_route_paths.dart';
import 'package:third_parties/routing.dart';

/// Router for offline_module module
class OfflineModuleRouter {
  /// Returns the routes for the offline_module module
  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: OfflineModuleRoutePaths.main,
        name: OfflineModuleRoutePaths.mainName,
        builder: (context, state) {
          return const OfflineDataPage();
        },
      ),
    ];
  }
}
