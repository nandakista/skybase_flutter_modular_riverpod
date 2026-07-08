# Profile Module

User profile feature for QCSHARP Mobile app.

## Features

- User profile screen (placeholder for future implementation)
- Database viewer (development tool)
- Language selector
- Logout functionality

## Dependencies

### Core Packages
- `core_auth` - Authentication and session management
- `core_di` - Dependency injection (database provider)
- `core_foundation` - Logging and utilities

### Shared Packages
- `app_locale` - Translations
- `app_config` - Configuration constants
- `design_system` - UI components
- `resources` - Icons and images

### External
- `drift_db_viewer` - Database inspection tool

## Usage

```dart
import 'package:profile_module/profile_module.dart';

// Add routes to your router
GoRouter(
  routes: [
    ...ProfileRouter.routes(),
  ],
);
```

## Structure

```
lib/
├── src/
│   ├── presentation/
│   │   ├── constants/      # Design constants
│   │   └── screens/        # Profile screen
│   └── router/             # Routing configuration
└── profile_module.dart     # Public exports
```

## Development

```bash
# Run analysis
flutter analyze

# Run tests (when available)
flutter test
```
