import 'package:commons/src/config/app_flavors.dart';
import 'package:third_parties/logging.dart';

/// Log level configuration per flavor.
class LogLevels {
  // Private constructor to prevent instantiation
  LogLevels._();

  /// Get log level based on flavor.
  static LogLevel getLogLevel(AppFlavor flavor) {
    switch (flavor) {
      case AppFlavor.dev:
        return LogLevel.verbose; // Show all logs in dev
      case AppFlavor.staging:
        return LogLevel.verbose; // Show info and above in staging
      case AppFlavor.prod:
        return LogLevel.error; // Show only errors in prod
    }
  }
}
