# Core Foundation

> Foundational utilities, error handling, logging, and configuration for the QCSHARP application.

## Overview

`core_foundation` provides essential infrastructure used across all packages in the monorepo. This package is the lowest-level core package with no dependencies on other core packages.

## Responsibilities

- **Utilities**: Date/time helpers, formatters, validators, string extensions
- **Error Handling**: Failure types, exceptions, Either extensions
- **Logging**: AppLogger with Talker integration
- **Configuration**: App configuration and flavor management
- **Connectivity**: Network connectivity monitoring

## Public API

### Utilities
```dart
// Date helpers
DateHelper.formatDate(DateTime.now())
DateHelper.parseDate('2024-01-01')

// Format helpers
FormatHelper.formatCurrency(1000000)
FormatHelper.formatNumber(1234.56)

// Validators
InputValidators.email(email)
InputValidators.phone(phone)

// Extensions
'2024-01-01'.toDateTime()
DateTime.now().toFormattedString()
```

### Error Handling
```dart
// Failures
NetworkFailure(message: 'Connection failed')
ServerFailure(message: 'Server error', statusCode: 500)
ValidationFailure(message: 'Invalid input')

// Either extensions
result.toFuture()
result.toValue()
result.isRight
```

### Logging
```dart
AppLogger.info('Info message')
AppLogger.error('Error message', error, stackTrace)
AppLogger.debug('Debug message')
```

### Configuration
```dart
AppConfig.instance.apiBaseUrl
AppConfig.instance.flavor
AppConfig.instance.isProduction
```

## Dependencies

- `dartz` - Functional programming (Either, Option)
- `intl` - Internationalization and formatting
- `uuid` - UUID generation
- `talker_flutter` - Logging framework
- `connectivity_plus` - Network connectivity monitoring

## Usage Example

```dart
import 'package:core_foundation/core_foundation.dart';

// Use utilities
final formattedDate = DateHelper.formatDate(DateTime.now());
final isValid = InputValidators.email('test@example.com');

// Handle errors with Either
Either<Failure, User> result = await getUserUseCase();
result.fold(
  (failure) => AppLogger.error('Failed to get user', failure),
  (user) => AppLogger.info('User loaded: ${user.name}'),
);

// Check connectivity
final isOnline = await ConnectivityMonitor.isOnline();
```

## Package Structure

```
packages/core/core_foundation/
├── lib/
│   ├── src/
│   │   ├── config/
│   │   │   └── app_config.dart
│   │   ├── connectivity/
│   │   │   └── connectivity_monitor.dart
│   │   ├── error/
│   │   │   ├── exceptions.dart
│   │   │   ├── failures.dart
│   │   │   └── either_extensions.dart
│   │   ├── logging/
│   │   │   └── app_logger.dart
│   │   └── utils/
│   │       ├── helpers/
│   │       ├── extensions/
│   │       └── validators/
│   └── core_foundation.dart
└── pubspec.yaml
```

## Development

### Code Generation
This package does not require code generation.

### Testing
```bash
flutter test
```

## Related Packages

- Used by: All packages in the monorepo
- Depends on: `third_parties` only
