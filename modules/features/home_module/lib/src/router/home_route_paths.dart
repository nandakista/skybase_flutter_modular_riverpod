/// Route path constants for home module.
///
/// Centralizes all route paths to avoid magic strings and enable
/// easy refactoring.
class HomeRoutePaths {
  HomeRoutePaths._();

  /// Home screen path (main dashboard)
  ///
  /// This is the default landing page after authentication.
  /// Displays farm selection, pond list, and dashboard summary.
  static const String home = '/';

  /// Home screen route name
  static const String homeName = 'home';
}
