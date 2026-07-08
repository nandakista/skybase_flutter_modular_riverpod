/// Profile module for QCSHARP Mobile app.
///
/// This module provides:
/// - User profile screen
/// - Database viewer (development tool)
/// - Language selector
/// - Logout functionality
///
/// Usage:
/// ```dart
/// import 'package:profile_module/profile_module.dart';
///
/// // Add routes to your router
/// GoRouter(
///   routes: [
///     ...ProfileRouter.routes(),
///   ],
/// );
/// ```
library profile_module;

// Locale - Public API
export 'src/locale/profile_module_resolver.dart';

// Presentation
export 'src/pages/profile/profile_screen.dart';
export 'src/router/profile_route_paths.dart';
// Router
export 'src/router/profile_router.dart';
