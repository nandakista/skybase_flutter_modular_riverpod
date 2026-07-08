# Auth Module

Authentication module for QCSHARP Mobile application.

## Overview

This module handles all authentication-related functionality including:
- User login (email and phone)
- Session management
- Token refresh
- Logout
- Authentication state management

## Architecture

The module follows Clean Architecture principles with three layers:

### Domain Layer
- **Entities**: `LoginRequest`, `LoginResponse`
- **Repositories**: `AuthRepository` (interface)
- **Use Cases**: 
  - `LoginWithEmail`
  - `LoginWithPhone`
  - `Logout`
  - `RefreshToken`
  - `GetCurrentSession`
- **Events**: `AuthEventBus`

### Data Layer
- **Data Sources**: `AuthRemoteDataSource` (API integration)
- **Models**: `LoginResponseModel` (with Freezed)
- **Repositories**: `AuthRepositoryImpl` (implementation)

### Presentation Layer
- **Screens**: `LoginScreen`
- **Providers**: Auth state, session, logout, token refresh providers
- **Widgets**: Login form components
- **Hooks**: Login form hooks and validation

### Router Layer
- **Routes**: Login route definition
- **Navigation**: Type-safe navigation helpers

## Dependencies

### Core Packages
- `core_foundation` - Utilities, error handling, logging
- `core_data` - Network client, storage, database

### Shared Packages
- `resources` - Icons, images, fonts
- `app_locale` - Translations (auth namespace)
- `design_system` - UI components and theme

### Utilities
- `third_parties` - Third-party package facade

## Usage

### Import

```dart
import 'package:auth_module/auth_module.dart';
```

### Routing

```dart
// In app router
routes: [
  ...AuthRouter.routes(),
]
```

### Navigation

```dart
// Navigate to login
AuthRouter.goToLogin(context);

// Or use path
context.go(AuthRoutePaths.login);
```

### Authentication State

```dart
// Watch auth state
final authState = ref.watch(authStateProvider);

authState.when(
  loading: () => CircularProgressIndicator(),
  data: (isAuthenticated) => isAuthenticated ? HomeScreen() : LoginScreen(),
  error: (error, stack) => ErrorScreen(error: error),
);
```

### Session Management

```dart
// Get current session
final session = ref.watch(sessionProvider);

// Logout
ref.read(logoutProvider);
```

## Testing

Run tests:
```bash
cd packages/features/auth_module
fvm flutter test
```

Run analysis:
```bash
fvm flutter analyze
```

## Code Generation

Generate code (Freezed, Riverpod, JSON):
```bash
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

## Migration Notes

This module was extracted from `lib/features/auth` as part of Phase 3.1 of the modular architecture migration.

**Migration Date**: 2025-12-19
**Migrated Files**: 45 Dart files
**Dependencies Updated**: 30+ files across the application
