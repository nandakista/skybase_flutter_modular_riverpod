/// Third-party facade package for QCSHARP
///
/// This package provides centralized management of all external dependencies.
///
/// ## Usage
///
/// Instead of importing packages directly:
/// ```dart
/// import 'package:riverpod/riverpod.dart';
/// import 'package:go_router/go_router.dart';
/// ```
///
/// Import via facade:
/// ```dart
/// import 'package:third_parties/riverpod.dart';
/// import 'package:third_parties/routing.dart';
/// ```
///
/// ## Benefits
///
/// - Single source of truth for package versions
/// - Easy dependency upgrades
/// - Consistent imports across all modules
/// - Can add custom wrappers if needed
library third_parties;

// Re-export all category facades
export 'connectivity.dart';
export 'data.dart';
export 'device_info.dart';
export 'device_preview.dart';
export 'drift.dart';
export 'image.dart';
export 'localization.dart';
export 'logging.dart';
export 'riverpod.dart';
export 'routing.dart';
export 'ui.dart';
export 'utils.dart';
export 'version_updater.dart';
