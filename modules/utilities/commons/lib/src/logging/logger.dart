import 'package:commons/src/config/app_config.dart';
import 'package:commons/src/config/app_flavors.dart';
import 'package:commons/src/logging/log_levels.dart';
import 'package:third_parties/logging.dart';

/// Application logger using Talker.
///
/// Provides a singleton logger instance with support for:
/// - Multiple log levels (verbose, debug, info, warning, error, critical)
/// - Lazy evaluation for performance
/// - Log level filtering based on environment
/// - Automatic log history management
class AppLogger {
  // Private constructor to prevent instantiation
  AppLogger._();

  static Talker? _instance;

  /// Get logger instance.
  static Talker get instance {
    _instance ??= _createLogger();
    return _instance!;
  }

  /// Create logger instance based on configuration.
  static Talker _createLogger() {
    // Default to dev config if not initialized
    const config = AppConfig.dev;
    return _createLoggerWithConfig(config);
  }

  /// Create logger with specific configuration.
  static Talker _createLoggerWithConfig(AppConfig config) {
    return TalkerFlutter.init(
      settings: TalkerSettings(enabled: config.enableLogging),
      logger: TalkerLogger(
        settings: TalkerLoggerSettings(
          // Enable/disable logging based on config
          enable: config.enableLogging,
          // Use centralized log level configuration
          level: LogLevels.getLogLevel(config.flavor),
          // Disable colors in production for better log parsing
          enableColors: config.flavor != AppFlavor.prod,
        ),
      ),
    );
  }

  /// Initialize logger with configuration.
  static void initialize(AppConfig config) {
    _instance = _createLoggerWithConfig(config);
  }

  /// Log verbose message (most detailed).
  ///
  /// Use for very detailed diagnostic information.
  /// Only logged in debug/dev mode.
  static void verbose(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.verbose(message, exception, stackTrace);
  }

  /// Log debug message.
  ///
  /// Use for diagnostic information useful for debugging.
  /// Disabled in production.
  static void debug(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.debug(message, exception, stackTrace);
  }

  /// Log info message.
  ///
  /// Use for general informational messages.
  static void info(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.info(message, exception, stackTrace);
  }

  /// Log warning message.
  ///
  /// Use for potentially harmful situations or deprecated features.
  static void warning(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.warning(message, exception, stackTrace);
  }

  /// Log error message.
  ///
  /// Use for error events that might still allow the application to continue.
  static void error(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.error(message, exception, stackTrace);
  }

  /// Log critical error.
  ///
  /// Use for very severe error events that might cause the application to abort.
  static void critical(
    dynamic message, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;
    instance.critical(message, exception, stackTrace);
  }

  /// Log with lazy evaluation for performance.
  ///
  /// The [messageBuilder] function is only called if logging is enabled.
  /// This prevents unnecessary string interpolation and object creation.
  ///
  /// Example:
  /// ```dart
  /// AppLogger.lazy(
  ///   LogLevel.debug,
  ///   () => 'Farm count: ${farmData.farms.length}', // Only evaluated if logging enabled
  /// );
  /// ```
  static void lazy(
    LogLevel level,
    String Function() messageBuilder, [
    dynamic exception,
    StackTrace? stackTrace,
  ]) {
    if (!_shouldLog) return;

    final message = messageBuilder();

    switch (level) {
      case LogLevel.verbose:
        instance.verbose(message, exception, stackTrace);
      case LogLevel.debug:
        instance.debug(message, exception, stackTrace);
      case LogLevel.info:
        instance.info(message, exception, stackTrace);
      case LogLevel.warning:
        instance.warning(message, exception, stackTrace);
      case LogLevel.error:
        instance.error(message, exception, stackTrace);
      case LogLevel.critical:
        instance.critical(message, exception, stackTrace);
    }
  }

  /// Log object with pretty formatting (useful for debugging complex objects).
  ///
  /// Example:
  /// ```dart
  /// AppLogger.logObject({
  ///   'simulation': simulationData,
  ///   'parameters': parameters,
  /// });
  /// ```
  static void logObject(
    dynamic object, {
    LogLevel level = LogLevel.debug,
    String? title,
  }) {
    if (!_shouldLog) return;

    final message = title != null ? '$title:\n$object' : object.toString();

    switch (level) {
      case LogLevel.verbose:
        instance.verbose(message);
      case LogLevel.debug:
        instance.debug(message);
      case LogLevel.info:
        instance.info(message);
      case LogLevel.warning:
        instance.warning(message);
      case LogLevel.error:
        instance.error(message);
      case LogLevel.critical:
        instance.critical(message);
    }
  }

  /// Check if logging should be performed.
  ///
  /// This is a fast check to avoid unnecessary work when logging is disabled.
  static bool get _shouldLog {
    // Quick check: if instance doesn't exist yet, check default config
    if (_instance == null) {
      return AppConfig.dev.enableLogging;
    }
    // If instance exists, check its settings
    return _instance!.settings.enabled;
  }

  /// Clear log history.
  static void clear() {
    instance.cleanHistory();
  }

  /// Get all logged messages (for debugging or exporting).
  static List<TalkerData> get history => instance.history;

  /// Log navigation event to track page changes in history
  static void logNavigation(String fromPage, String toPage) {
    debug(
      '[NAVIGATION] $fromPage → $toPage (History items: ${history.length})',
    );
  }

  /// Get filtered history for specific log types
  static List<TalkerData> getFilteredHistory({
    bool includeHttp = true,
    bool includeDebug = true,
    bool includeInfo = true,
    bool includeWarning = true,
    bool includeError = true,
    int? maxItems,
  }) {
    var filtered = history.where((log) {
      final message = log.message?.toLowerCase() ?? '';

      // Include HTTP logs if requested
      if (includeHttp &&
          (message.contains('http') ||
              message.contains('dio') ||
              message.contains('get') ||
              message.contains('post') ||
              message.contains('put') ||
              message.contains('delete'))) {
        return true;
      }

      // Include other logs based on filters (level filtering removed since TalkerData doesn't have level property)
      return !message.contains('http') && !message.contains('dio');
    }).toList();

    // Sort by timestamp (newest first)
    filtered.sort((a, b) => b.time.compareTo(a.time));

    // Limit items if specified
    if (maxItems != null && filtered.length > maxItems) {
      filtered = filtered.take(maxItems).toList();
    }

    return filtered;
  }

  /// Force clean history (useful for testing)
  static void forceCleanHistory() {
    instance.cleanHistory();
    debug('[Talker] History cleaned manually');
  }
}
