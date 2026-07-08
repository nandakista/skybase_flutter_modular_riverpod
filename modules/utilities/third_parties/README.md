# third_parties

Facade package for all external dependencies in QCSHARP mobile application.

## Purpose

This package provides centralized management of all external dependencies used across the QCSHARP monorepo.

## Benefits

1. **Version Management**: Update one file to upgrade across entire project
2. **Consistency**: All modules use same versions
3. **Flexibility**: Easy to swap implementations
4. **Wrappers**: Can add custom wrappers if needed
5. **Documentation**: Single place to document dependency choices

## Usage

### Before (Direct imports)

```dart
import 'package:riverpod/riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:talker_flutter/talker_flutter.dart';
```

### After (Facade imports)

```dart
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/connectivity.dart';
import 'package:third_parties/logging.dart';
```

## Available Facades

| Facade | Packages | Use For |
|--------|----------|---------|
| `riverpod.dart` | riverpod, hooks_riverpod, flutter_hooks, riverpod_annotation | State management |
| `routing.dart` | go_router | Navigation |
| `data.dart` | drift, dio, dartz, freezed, json | Data layer |
| `ui.dart` | flutter_svg | UI components |
| `utils.dart` | intl, uuid | Utilities |
| `connectivity.dart` | connectivity_plus | Network connectivity |
| `logging.dart` | talker_flutter, talker_dio_logger | Logging |

## Adding New Dependencies

1. Add to `pubspec.yaml`
2. Create/update export file (e.g., `lib/new_category.dart`)
3. Export from main `third_parties.dart`
4. Update this README

## Migration Strategy

- ✅ New code uses facade immediately
- ⚠️ Existing code migrates gradually (not urgent)
- 🎯 Target: 100% adoption

## Version History

- **1.1.0** (2025-12-17): Added connectivity and logging facades
- **1.0.0** (2025-12-17): Initial release
