/// Central route registry for the QCSHARP application.
///
/// This package aggregates routes from all feature modules and provides
/// a single GoRouter instance for the app to use.
///
/// ## Architecture
/// - **Feature modules** define routes (source of truth)
/// - **app_routes package** registers routes (aggregation)
/// - **App level** uses app_routes (no route knowledge)
///
/// ## Usage
/// ```dart
/// import 'package:app_routes/app_routes.dart';
///
/// class App extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final authState = ref.watch(authStateProvider);
///     final router = AppRouter.createRouter(ref, authState);
///
///     return MaterialApp.router(
///       routerConfig: router,
///       // ...
///     );
///   }
/// }
/// ```
library app_routes;

export 'src/app_router.dart';
