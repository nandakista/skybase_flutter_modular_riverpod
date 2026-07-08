# JAPFA QCSHARP Mobile - Modular Monorepo

> **Production-ready Flutter offline-first mobile application** for Agro Farm Management System (QCSHARP) built with **Clean Architecture**, **Riverpod**, and **Material Design 3**.

[![Flutter](https://img.shields.io/badge/Flutter-3.35.0+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9.0+-blue.svg)](https://dart.dev)
[![Melos](https://img.shields.io/badge/Melos-7.x-green.svg)](https://melos.invertase.dev)

## 🏗️ Architecture

This project uses a **modular monorepo architecture** with **23 packages** organized by responsibility:

```
app-mobile-qcsharp/
├── apps/qcsharp_mobile/              # Main application (1)
├── packages/
│   ├── features/                  # Feature modules (8)
│   │   ├── auth_module
│   │   ├── home_module
│   │   ├── profile_module
│   │   ├── graph_module
│   │   ├── input_data_module
│   │   ├── lab_request_module
│   │   ├── pond_module
│   │   └── cultivation_calculator_module
│   ├── core/                      # Core infrastructure (6)
│   │   ├── core_auth
│   │   ├── core_data
│   │   ├── core_di
│   │   ├── core_foundation
│   │   ├── core_notifications
│   │   └── core_scheduler
│   ├── shared/                    # Shared resources (4)
│   │   ├── resources
│   │   ├── app_config
│   │   ├── app_locale
│   │   └── master_data
│   ├── design_system/             # UI components (1)
│   └── utilities/                 # Utilities (2)
│       ├── app_routes
│       └── third_parties
└── docs/                          # Documentation
```

### Package Layers

```mermaid
graph TD
    App[apps/qcsharp_mobile]
    Features[Feature Modules]
    Core[Core Packages]
    Shared[Shared Resources]
    Design[Design System]
    Utils[Utilities]
    
    App --> Features
    App --> Core
    App --> Shared
    App --> Design
    App --> Utils
    
    Features --> Core
    Features --> Shared
    Features --> Design
    Features --> Utils
    
    Design --> Shared
    Design --> Core
    Design --> Utils
    
    Core --> Utils
    Shared --> Utils
```

## 🚀 Quick Start

### Prerequisites

- Flutter SDK >=3.35.0
- Dart SDK >=3.9.0
- [FVM](https://fvm.app) (recommended)
- [Melos](https://melos.invertase.dev) 7.x

### Installation

```bash
# 1. Clone repository
git clone <repository-url>
cd app-mobile-qcsharp

# 2. Bootstrap workspace (installs dependencies for all packages)
melos bootstrap

# 3. Generate code for all packages
melos run generate

# 4. Run the app
cd apps/qcsharp_mobile
fvm flutter run --flavor dev -t lib/main_dev.dart
```

## 📦 Workspace Commands

### Melos Scripts

```bash
# Bootstrap workspace
melos bootstrap

# Run analysis on all packages
melos run analyze

# Run tests on all packages
melos run test

# Generate code for all packages
melos run generate

# Clean all packages
melos run clean

# Format code
melos run format

# Check dependency rules
melos run check:deps

# Generate dependency graph
melos run graph
```

### Building

```bash
# Navigate to app directory
cd apps/qcsharp_mobile

# Build APK (staging)
fvm flutter build apk --flavor staging -t lib/main_staging.dart

# Build APK (production)
fvm flutter build apk --flavor prod -t lib/main_prod.dart

# Build iOS (production)
fvm flutter build ios --flavor prod -t lib/main_prod.dart
```

## 🎯 Key Features

### Business Features

- **Harvest Calculator**: Advanced simulation engine for biomass, feed, and revenue calculations
- **Pond Management**: Complete aquaculture pond monitoring system
- **Lab Requests**: Laboratory analysis request and result tracking
- **Input Data**: Comprehensive data collection for farm operations
- **Analytics & Graphs**: Real-time data visualization and reporting
- **User Management**: Authentication, profile management, and role-based access

### Technical Features

- ✅ **Offline-First**: 100% functional offline with automatic sync
- ✅ **Modular Architecture**: 23 independent packages with clear boundaries
- ✅ **Clean Architecture**: Separation of concerns across all features
- ✅ **Material Design 3**: Modern UI with Material You design system
- ✅ **Type-Safe DI**: Riverpod with code generation
- ✅ **Declarative Routing**: GoRouter with type-safe navigation
- ✅ **Local Database**: Drift (SQLite) with offline sync
- ✅ **Network Layer**: Dio with interceptors and retry logic
- ✅ **Error Handling**: Either pattern with dartz
- ✅ **Comprehensive Logging**: Talker with flavor-based configuration

## 📚 Documentation

- [Migration Roadmap](docs/flutter_modular_migration/MIGRATION_ROADMAP.md) - Complete migration journey
- [Architecture Rules](docs/flutter_modular_migration/ARCHITECTURE_RULES.md) - Package dependency rules
- [Package Template Guide](docs/flutter_modular_migration/PACKAGE_TEMPLATE_GUIDE.md) - Creating new packages
- [Module Router Guide](docs/flutter_modular_migration/MODULE_ROUTER_GUIDE.md) - Routing patterns
- [Offline-First Architecture](OFFLINE_FIRST_ARCHITECTURE.md) - Sync mechanism details

## 🏛️ Architecture Principles

### 1. Package Independence
- Each package builds independently
- No circular dependencies
- Clear public APIs via barrel files

### 2. Dependency Rules
- Features depend on Core, not other Features
- Core packages are app-agnostic
- Shared resources are truly shared
- All external dependencies via `third_parties` facade

### 3. Clean Architecture
- **Data Layer**: API calls, database, models
- **Domain Layer**: Business logic, entities, use cases
- **Presentation Layer**: UI, state management, screens

### 4. Offline-First
- All features work 100% offline
- Queue-based sync mechanism
- Automatic conflict resolution
- Background sync with WorkManager

## 🛠️ Tech Stack

### Core
- **Flutter**: >=3.35.0
- **Dart**: >=3.9.0
- **Melos**: 7.x (monorepo management)

### State Management
- **Riverpod**: 2.6.1 (DI + state management)
- **Flutter Hooks**: 0.20.5 (functional components)

### Data & Storage
- **Drift**: 2.28.2 (type-safe SQLite ORM)
- **Dio**: 5.4.3 (HTTP client)
- **Flutter Secure Storage**: 9.2.4 (encrypted storage)

### UI & Design
- **Material Design 3**: Built-in Flutter Material 3
- **GoRouter**: 14.8.1 (declarative routing)
- **Flutter SVG**: 2.2.3 (SVG support)

### Code Generation
- **Freezed**: 2.5.8 (immutable classes)
- **JSON Serializable**: 6.9.5 (JSON serialization)
- **Riverpod Generator**: 2.6.4 (provider generation)

## 🧪 Testing

```bash
# Run all tests
melos run test

# Run tests for specific package
cd packages/features/auth_module
flutter test

# Run tests with coverage
flutter test --coverage
```

## 🤝 Contributing

### Development Workflow

1. Create feature branch from `development`
2. Make changes in relevant package(s)
3. Run `melos run analyze` to check code quality
4. Run `melos run test` to ensure tests pass
5. Update documentation if needed
6. Create pull request

### Code Standards

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `very_good_analysis` linting rules
- Maintain Clean Architecture separation
- Ensure offline-first functionality
- Write tests for new features

### Adding New Packages

See [Package Template Guide](docs/flutter_modular_migration/PACKAGE_TEMPLATE_GUIDE.md) for detailed instructions.

## 📊 Project Stats

- **Total Packages**: 23
- **Feature Modules**: 8
- **Core Packages**: 6
- **Shared Packages**: 4
- **Lines of Code**: ~50,000+
- **Test Coverage**: TBD

## 🎓 Learning Resources

- [Melos Documentation](https://melos.invertase.dev/)
- [Flutter Modular Architecture](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
- [Clean Architecture in Flutter](https://resocoder.com/flutter-clean-architecture-tdd/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Drift Documentation](https://drift.simonbinder.eu/)

## 📄 License

[Your License Here]

---

**Built with ❤️ for JAPFA Aquaculture Farmers**
