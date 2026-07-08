# BaseCode Mobile App

> Main Flutter application for JAPFA Standard Architecture

## Overview

This is the main application package that wires together all feature modules, core packages, and shared resources into a cohesive offline-first mobile application for aquaculture farm management.

## Responsibilities

- **Application Shell**: Main app structure and initialization
- **Routing**: Central router configuration using GoRouter
- **Dependency Injection**: App-level provider configuration
- **Background Tasks**: WorkManager integration for offline sync
- **Flavors**: Multi-environment configuration (dev/staging/prod)

## Architecture

The app follows a **thin shell** pattern:
- Minimal business logic (wiring only)
- All features in separate packages
- All core functionality in core packages
- App just connects the pieces

## Structure

```
apps/
├── lib/
│   ├── core/
│   │   ├── di/                    # App-level providers
│   │   └── scheduler/             # Background task handlers
│   ├── router/
│   │   └── app_router.dart        # Main router configuration
│   ├── app.dart                   # App widget
│   ├── main.dart                  # Default entry point
│   ├── main_dev.dart              # Development flavor
│   ├── main_staging.dart          # Staging flavor
│   └── main_prod.dart             # Production flavor
├── android/                       # Android configuration
├── ios/                           # iOS configuration
└── pubspec.yaml                   # App dependencies
```

## Running the App

### Development
```bash
fvm flutter run --flavor dev -t lib/main_dev.dart --dart-define=APP_FLAVOR=dev
```

### Staging
```bash
fvm flutter run --flavor staging -t lib/main_staging.dart --dart-define=APP_FLAVOR=staging
```

### Production
```bash
fvm flutter run --flavor prod -t lib/main_prod.dart --dart-define=APP_FLAVOR=prod
```

## Building

### Staging Environment (apk & ipa)
```bash
make build_staging
```

### Production (apk & ipa)
```bash
make build_prod
```

### Release (aab & ios)
```bash
make build_release
```

## Code Generation

```bash
# Generate Riverpod providers
dart run build_runner build --delete-conflicting-outputs
```

## Testing

```bash
flutter test
```

## Flavors

| Flavor | API Endpoint | Purpose |
|--------|-------------|---------|
| dev | Development API | Local development |
| staging | Staging API | QA testing |
| prod | Production API | Live users |

## Background Tasks

The app uses WorkManager for background sync:
- **Sync Worker**: Periodic sync of offline data
- **Task Handlers**: Feature-specific task execution
- **Connectivity Monitoring**: Auto-sync when online

## Key Files

- `lib/app.dart` - Main app widget with router and theme
- `lib/router/app_router.dart` - GoRouter configuration
- `lib/core/di/app_providers.dart` - App-level Riverpod providers
- `lib/core/scheduler/` - Background task configuration

## Architecture Decisions

### Why Thin Shell?
- **Separation of Concerns**: Business logic in feature modules
- **Testability**: Features can be tested independently
- **Reusability**: Core packages are app-agnostic
- **Maintainability**: Clear boundaries between layers

### Why Multiple Entry Points?
- **Environment Isolation**: Different configs per environment
- **Build Optimization**: Tree-shaking per flavor
- **Developer Experience**: Easy environment switching

## Contributing

When adding new features:
1. Create feature module in `packages/features/`
2. Add module to `pubspec.yaml` dependencies
3. Register routes in `lib/router/app_router.dart`
4. Add providers to `lib/core/di/` if needed
5. Add background tasks to `lib/core/scheduler/` if needed

## Related Documentation

- [Migration Roadmap](../../docs/flutter_modular_migration/MIGRATION_ROADMAP.md)
- [Architecture Rules](../../docs/flutter_modular_migration/ARCHITECTURE_RULES.md)
- [Module Router Guide](../../docs/flutter_modular_migration/MODULE_ROUTER_GUIDE.md)
