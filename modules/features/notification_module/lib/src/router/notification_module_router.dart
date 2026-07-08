import 'package:notification_module/src/pages/notification_list/notification_list_page.dart';
import 'package:notification_module/src/router/notification_module_route_paths.dart';
import 'package:third_parties/routing.dart';

/// Router for notification_module module
class NotificationModuleRouter {
  /// Returns the routes for the notification_module module
  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: NotificationModuleRoutePaths.main,
        name: NotificationModuleRoutePaths.mainName,
        builder: (context, state) {
          return const NotificationListPage();
        },
      ),
    ];
  }
}
