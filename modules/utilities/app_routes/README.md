# App Routes

Centralized route path registry for cross-feature navigation in the QCSHARP application.

## Purpose

This utility package provides a **single source of truth** for route paths that are intentionally exposed for cross-feature navigation, following JAPFA architectural standards.

## Why This Package?

According to JAPFA standards, **feature modules cannot depend on other feature modules**. This package solves the cross-feature navigation problem by:

- ✅ Providing a shared utility that all modules can depend on
- ✅ Containing only intentionally exposed route paths
- ✅ Maintaining clear ownership documentation
- ✅ Enabling type-safe navigation across features

## Architecture

```
app_routes/
├── app_level_routes.dart          # App-level routes (home, shell)
└── feature_routes/                # Feature-specific routes
    ├── cultivation_calculator_routes.dart
    ├── lab_request_routes.dart
    ├── pond_routes.dart
    ├── profile_routes.dart
    ├── graph_routes.dart
    └── input_data_routes.dart
```

## Usage

### Import the Package

```dart
import 'package:app_routes/app_routes.dart';
```

### Navigate to Features

```dart
// Navigate to cultivation calculator
context.push(CultivationCalculatorRoutes.home);

// Navigate to lab request list
context.push(LabRequestRoutes.list);

// Navigate to pond detail
context.push(PondRoutes.detail);

// Navigate to profile
context.push(ProfileRoutes.profile);
```

## Available Routes

### App-Level Routes (`AppLevelRoutes`)
- `home` - Main dashboard
- `graph` - Graph screen
- `inputData` - Input data screen
- `pond` - Pond list (base path)
- `profile` - Profile screen

### Cultivation Calculator (`CultivationCalculatorRoutes`)
- `home` - Simulation list
- `createCycle` - Create cycle simulation
- `createAgent` - Create agent simulation
- `results` - View results

### Lab Request (`LabRequestRoutes`)
- `list` - Lab request list
- `form` - Create lab request
- `info` - Lab request info
- `detail` - Lab request detail (`:id`)
- `results` - Lab test results (`:id/results`)

### Pond (`PondRoutes`)
- `list` - Pond list
- `detail` - Pond detail (`:id`)

### Profile (`ProfileRoutes`)
- `profile` - Profile screen

### Graph (`GraphRoutes`)
- `graph` - Graph screen

### Input Data (`InputDataRoutes`)
- `inputData` - Input data screen

## Adding New Routes

When adding a new feature that needs cross-feature navigation:

1. Create a new file in `lib/src/feature_routes/your_feature_routes.dart`
2. Document the owning module
3. Export from `lib/app_routes.dart`
4. Update this README

Example:

```dart
/// Your Feature module route paths.
///
/// **Owned by**: `your_feature_module`
class YourFeatureRoutes {
  YourFeatureRoutes._();

  static const String home = '/your-feature';
  static const String homeName = 'your-feature';
}
```

## Best Practices

1. **Only expose routes meant for cross-feature navigation**
2. **Keep internal module routes in the module's own router**
3. **Document which module owns each route class**
4. **Use descriptive route names**
5. **Follow existing naming conventions**

## Dependency Flow

```
home_module → app_routes ✅
cultivation_calculator_module → app_routes ✅
lab_request_module → app_routes ✅
[all feature modules] → app_routes ✅
```

This ensures no feature-to-feature dependencies while enabling cross-navigation.

## License

Proprietary - Japfa Comfeed Indonesia
