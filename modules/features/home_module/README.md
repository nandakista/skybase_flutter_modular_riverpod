# Home Module

Dashboard and farm/pond selection module for QCSHARP Mobile application.

## Features

- Home dashboard with summary statistics
- Farm selection and management
- Pond list display with filtering
- Banner carousel
- Input data quick actions
- Master data synchronization

## Public API

### Router
- `HomeRouter.routes()` - Module route definitions
- `HomeRouter.goToHome(context)` - Navigate to home screen
- `HomeRoutePaths.home` - Home route path constant

### Providers
- `homeProvider` - Main home data provider
- `farmListNotifierProvider` - Farm selection state management
- `masterDataSyncProvider` - Master data synchronization

### Entities
- `FarmListData` - Farm selection context (used by other modules)
- `PondListData` - Pond list data
- `HomeData` - Complete home screen data

### Screens
- `HomeScreen` - Main dashboard screen

## Dependencies

- `core_auth` - Session management
- `master_data` - Farm/pond entities
- `design_system` - UI components
- `app_locale` - Common translations

## Usage

```dart
import 'package:home_module/home_module.dart';

// Access farm selection
final farmList = ref.watch(farmListNotifierProvider);

// Navigate to home
HomeRouter.goToHome(context);
// or
context.go(HomeRoutePaths.home);
```

## Architecture

This module follows the modular routing pattern where each feature module owns and exports its own routes. The router is integrated into the app router using:

```dart
// app_router.dart
...HomeRouter.routes()
```
