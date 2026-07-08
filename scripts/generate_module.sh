#!/bin/bash

# ==============================================================================
# Flutter Module Generator for Basecode Mobile Monorepo
# ==============================================================================
# This script generates a new Flutter feature module with:
# - Complete directory structure
# - Locale setup with module resolver
# - Router configuration
# - Translation files (en/id)
# - Automatic melos integration
# - Auto-registration in app_router.dart
#
# Usage: sh ./scripts/generate_module.sh
# ==============================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Project root directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ==============================================================================
# Helper Functions
# ==============================================================================

print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Convert snake_case to PascalCase
to_pascal_case() {
    # Use awk for cross-platform compatibility
    echo "$1" | awk -F_ '{for(i=1;i<=NF;i++){$i=toupper(substr($i,1,1)) substr($i,2)}} 1' OFS=''
}

# Convert snake_case to kebab-case
to_kebab_case() {
    echo "$1" | sed 's/_/-/g'
}

# Convert snake_case to Title Case with spaces
to_title_case() {
    # Use awk for cross-platform compatibility
    echo "$1" | awk -F_ '{for(i=1;i<=NF;i++){$i=toupper(substr($i,1,1)) substr($i,2)}} 1' OFS=' '
}

# Validate package name (must be snake_case)
validate_package_name() {
    if [[ ! "$1" =~ ^[a-z][a-z0-9_]*$ ]]; then
        return 1
    fi
    return 0
}

# ==============================================================================
# User Input Functions
# ==============================================================================

select_package_type() {
    print_header "Select Package Type"
    echo ""
    echo "1) general     - Modules directly under modules/ (e.g., data, domain)"
    echo "2) features    - Feature modules (e.g., auth_module, home_module)"
    echo "3) utilities   - Utility modules (e.g., design_system, commons)"
    echo ""
    
    while true; do
        read -p "Enter your choice (1-3): " choice
        case $choice in
            1) PACKAGE_TYPE="general"; PACKAGE_SUBDIR=""; REL_PATH_ROOT=".."; break;;
            2) PACKAGE_TYPE="features"; PACKAGE_SUBDIR="features/"; REL_PATH_ROOT="../.."; break;;
            3) PACKAGE_TYPE="utilities"; PACKAGE_SUBDIR="utilities/"; REL_PATH_ROOT="../.."; break;;
            *) print_error "Invalid choice. Please enter 1-3.";;
        esac
    done
    
    print_success "Selected package type: ${PACKAGE_TYPE}"
    echo ""
}

input_package_name() {
    print_header "Enter Package Name"
    echo ""
    print_info "Package name must be in snake_case (e.g., my_module, user_management)"
    print_info "For feature modules, it's recommended to use '_module' suffix"
    echo ""
    
    while true; do
        read -p "Package name: " PACKAGE_NAME
        
        if validate_package_name "$PACKAGE_NAME"; then
            # Check if package already exists
            PACKAGE_PATH="${PROJECT_ROOT}/modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
            if [ -d "$PACKAGE_PATH" ]; then
                print_error "Package '${PACKAGE_NAME}' already exists at ${PACKAGE_PATH}"
                continue
            fi
            break
        else
            print_error "Invalid package name. Must be snake_case (lowercase letters, numbers, underscores only)"
        fi
    done
    
    # Generate derived names
    MODULE_NAME=$(to_pascal_case "$PACKAGE_NAME")
    KEBAB_NAME=$(to_kebab_case "$PACKAGE_NAME")
    TITLE_NAME=$(to_title_case "$PACKAGE_NAME")
    
    print_success "Package name: ${PACKAGE_NAME}"
    print_info "Module class: ${MODULE_NAME}"
    print_info "Route path: /${KEBAB_NAME}"
    echo ""
}

input_package_description() {
    print_header "Enter Package Description"
    echo ""
    read -p "Description: " PACKAGE_DESCRIPTION
    
    if [ -z "$PACKAGE_DESCRIPTION" ]; then
        PACKAGE_DESCRIPTION="${TITLE_NAME} module for Basecode mobile app"
    fi
    
    print_success "Description: ${PACKAGE_DESCRIPTION}"
    echo ""
}

confirm_generation() {
    print_header "Confirmation"
    echo ""
    echo "Package Type:        ${PACKAGE_TYPE}"
    echo "Package Name:        ${PACKAGE_NAME}"
    echo "Module Class:        ${MODULE_NAME}"
    echo "Description:         ${PACKAGE_DESCRIPTION}"
    echo "Location:            modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
    echo ""
    
    read -p "Generate this module? (y/n): " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        print_warning "Module generation cancelled."
        exit 0
    fi
    echo ""
}

# ==============================================================================
# Directory Creation Functions
# ==============================================================================

create_directory_structure() {
    print_header "Creating Directory Structure"
    
    PACKAGE_PATH="${PROJECT_ROOT}/modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
    
    # Create main directories with Clean Architecture layers

    # Domain layer
#    mkdir -p "${PACKAGE_PATH}/lib/src/domain/entities"
#    mkdir -p "${PACKAGE_PATH}/lib/src/domain/repositories"
#    mkdir -p "${PACKAGE_PATH}/lib/src/domain/usecases"

    # Data layer
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/datasources/local"
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/datasources/remote"
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/models"
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/repositories"
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/mappers"
#    mkdir -p "${PACKAGE_PATH}/lib/src/data/services"

    mkdir -p "${PACKAGE_PATH}/lib/src/pages/screens"
    mkdir -p "${PACKAGE_PATH}/lib/src/pages/widgets"
    
    # Locale
    mkdir -p "${PACKAGE_PATH}/lib/src/locale/translations"
    
    # Router
    mkdir -p "${PACKAGE_PATH}/lib/src/router"
    
    # Test
    mkdir -p "${PACKAGE_PATH}/test"
    
    print_success "Created directory structure at ${PACKAGE_PATH}"
    echo ""
}

# ==============================================================================
# File Generation Functions
# ==============================================================================

generate_pubspec() {
    print_info "Generating pubspec.yaml..."
    
    cat > "${PACKAGE_PATH}/pubspec.yaml" << EOF
name: ${PACKAGE_NAME}
description: ${PACKAGE_DESCRIPTION}
version: 1.0.0
publish_to: none

environment:
  sdk: ">=3.9.0 <4.0.0"
  flutter: ">=3.35.0"

dependencies:
  flutter:
    sdk: flutter
  
  # Core modules
  data:
    path: ${REL_PATH_ROOT}/data
  domain:
    path: ${REL_PATH_ROOT}/domain
  master_data:
    path: ${REL_PATH_ROOT}/features/master_data
  
  # Core packages
  resources:
    path: ${REL_PATH_ROOT}/utilities/resources
  commons:
    path: ${REL_PATH_ROOT}/utilities/commons
  design_system:
    path: ${REL_PATH_ROOT}/utilities/design_system
  app_routes:
    path: ${REL_PATH_ROOT}/utilities/app_routes
  
  # Third-party facade
  third_parties:
    path: ${REL_PATH_ROOT}/utilities/third_parties

dev_dependencies:
  flutter_test:
    sdk: flutter
  
  build_runner: ^2.10.0
  freezed: ^3.2.3
  json_serializable: ^6.9.5
  riverpod_generator: ^3.0.3
  flutter_lints: ^3.0.0
  slang_build_runner: ^4.11.0

flutter:
  uses-material-design: true

resolution: workspace
EOF
    
    print_success "Generated pubspec.yaml"
}

generate_module_resolver() {
    print_info "Generating module resolver..."
    
    cat > "${PACKAGE_PATH}/lib/src/locale/${PACKAGE_NAME}_resolver.dart" << EOF
import 'package:domain/domain.dart';
import 'package:${PACKAGE_NAME}/src/locale/translations/strings.g.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';

part '${PACKAGE_NAME}_resolver.g.dart';

/// ${TITLE_NAME} module locale resolver.
///
/// Manages locale state for the ${PACKAGE_NAME} module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// \`\`\`dart
/// final locale = ref.watch(${PACKAGE_NAME}ResolverProvider);
/// Text(locale.translations.screenTitles.${PACKAGE_NAME});
/// \`\`\`
@Riverpod(keepAlive: true)
class ${MODULE_NAME}Resolver extends _\$${MODULE_NAME}Resolver {
  @override
  AppLocale build() {
    _initializeLocale();
    _listenToGlobalChanges();
    return LocaleSettings.currentLocale;
  }

  /// Initialize locale from global provider on first build
  Future<void> _initializeLocale() async {
    final globalLocale = ref.read(globalLocaleProvider);
    final localeCode = globalLocale.languageCode;
    AppLogger.debug(
      '[${MODULE_NAME}Resolver] Initializing locale: \$localeCode',
    );

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    AppLogger.debug('[${MODULE_NAME}Resolver] Locale set: \$localeCode');
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;
      AppLogger.debug(
        '[${MODULE_NAME}Resolver] Global locale changed from \${previous?.languageCode} to \$localeCode',
      );

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
      AppLogger.debug('[${MODULE_NAME}Resolver] Locale set to: \$localeCode');
    });
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_resolver.dart"
}

generate_router() {
    print_info "Generating router..."
    
    cat > "${PACKAGE_PATH}/lib/src/router/${PACKAGE_NAME}_router.dart" << EOF
import 'package:${PACKAGE_NAME}/src/router/${PACKAGE_NAME}_route_paths.dart';
import 'package:third_parties/routing.dart';

/// Router for ${PACKAGE_NAME} module
class ${MODULE_NAME}Router {
  /// Returns the routes for the ${PACKAGE_NAME} module
  static List<RouteBase> routes() {
    return [
      GoRoute(
        path: ${MODULE_NAME}RoutePaths.main,
        name: ${MODULE_NAME}RoutePaths.mainName,
        builder: (context, state) {
          // TODO: Replace with actual screen
          return const Placeholder();
        },
      ),
    ];
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_router.dart"
}

generate_route_paths() {
    print_info "Generating route paths..."
    
    cat > "${PACKAGE_PATH}/lib/src/router/${PACKAGE_NAME}_route_paths.dart" << EOF
/// Route path constants for ${PACKAGE_NAME} module
class ${MODULE_NAME}RoutePaths {
  // Route paths (must match Routes.dart in main app)
  static const String main = '/${KEBAB_NAME}';
  
  // Route names (must match Routes.dart in main app)
  static const String mainName = '${KEBAB_NAME}';
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_route_paths.dart"
}

generate_translations() {
    print_info "Generating translation files..."
    
    # English translations
    cat > "${PACKAGE_PATH}/lib/src/locale/translations/en.i18n.json" << EOF
{
  "common": {
    "screenTitle": "${TITLE_NAME}",
    "buttons": {
      "save": "Save",
      "cancel": "Cancel"
    }
  }
}
EOF
    
    # Indonesian translations
    cat > "${PACKAGE_PATH}/lib/src/locale/translations/id.i18n.json" << EOF
{
  "common": {
    "screenTitle": "${TITLE_NAME}",
    "buttons": {
      "save": "Simpan",
      "cancel": "Batal"
    }
  }
}
EOF
    
    print_success "Generated translation files (en.i18n.json, id.i18n.json)"
}

generate_domain_entity() {
    print_info "Generating domain entity..."
    
    cat > "${PACKAGE_PATH}/lib/src/domain/entities/${PACKAGE_NAME}_entity.dart" << EOF
/// ${TITLE_NAME} entity (domain layer).
///
/// Represents a ${PACKAGE_NAME} in the domain.
class ${MODULE_NAME}Entity {
  /// Creates a new instance of [${MODULE_NAME}Entity].
  const ${MODULE_NAME}Entity({
    required this.id,
    required this.name,
    this.description,
    this.createdAt,
  });

  /// Unique identifier
  final String id;

  /// Name
  final String name;

  /// Description (optional)
  final String? description;

  /// Created date (optional)
  final DateTime? createdAt;
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_entity.dart"
}

generate_domain_repository() {
    print_info "Generating domain repository interface..."
    
    cat > "${PACKAGE_PATH}/lib/src/domain/repositories/${PACKAGE_NAME}_repository.dart" << EOF
import 'package:commons/commons.dart';
import 'package:${PACKAGE_NAME}/src/domain/entities/${PACKAGE_NAME}_entity.dart';
import 'package:third_parties/data.dart';

/// Repository interface for ${TITLE_NAME} feature (domain layer).
///
/// This defines the contract for ${PACKAGE_NAME} operations.
/// Implementation is in the data layer.
abstract class ${MODULE_NAME}Repository {
  /// Get list of ${PACKAGE_NAME} items.
  ///
  /// Returns [Either] containing [Failure] on error or
  /// [List<${MODULE_NAME}Entity>] on success.
  Future<Either<Failure, List<${MODULE_NAME}Entity>>> getList();

  /// Get ${PACKAGE_NAME} detail by ID.
  ///
  /// Returns [Either] containing [Failure] on error or
  /// [${MODULE_NAME}Entity] on success.
  Future<Either<Failure, ${MODULE_NAME}Entity>> getDetail(String id);

  /// Create a new ${PACKAGE_NAME} item.
  ///
  /// Returns [Either] containing [Failure] on error or [bool] on success.
  Future<Either<Failure, bool>> create(${MODULE_NAME}Entity entity);
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_repository.dart"
}

generate_domain_usecase() {
    print_info "Generating domain usecase..."
    
    cat > "${PACKAGE_PATH}/lib/src/domain/usecases/get_${PACKAGE_NAME}_list.dart" << EOF
import 'package:commons/commons.dart';
import 'package:${PACKAGE_NAME}/src/domain/entities/${PACKAGE_NAME}_entity.dart';
import 'package:${PACKAGE_NAME}/src/domain/repositories/${PACKAGE_NAME}_repository.dart';
import 'package:third_parties/data.dart';

/// Use case for getting ${PACKAGE_NAME} list.
class Get${MODULE_NAME}List {
  /// Creates a new instance of [Get${MODULE_NAME}List].
  const Get${MODULE_NAME}List(this._repository);

  final ${MODULE_NAME}Repository _repository;

  /// Executes the use case.
  Future<Either<Failure, List<${MODULE_NAME}Entity>>> call() {
    return _repository.getList();
  }
}
EOF
    
    print_success "Generated get_${PACKAGE_NAME}_list.dart"
}

generate_data_model() {
    print_info "Generating data model..."
    
    cat > "${PACKAGE_PATH}/lib/src/data/models/${PACKAGE_NAME}_model.dart" << EOF
import 'package:${PACKAGE_NAME}/src/domain/entities/${PACKAGE_NAME}_entity.dart';
import 'package:third_parties/data.dart';

part '${PACKAGE_NAME}_model.freezed.dart';
part '${PACKAGE_NAME}_model.g.dart';

/// Data model for ${TITLE_NAME} (data layer).
@freezed
class ${MODULE_NAME}Model with _\$${MODULE_NAME}Model {
  /// Creates a new instance of [${MODULE_NAME}Model].
  const factory ${MODULE_NAME}Model({
    required String id,
    required String name,
    String? description,
    DateTime? createdAt,
  }) = _${MODULE_NAME}Model;

  /// Creates a [${MODULE_NAME}Model] from JSON.
  factory ${MODULE_NAME}Model.fromJson(Map<String, dynamic> json) =>
      _\$${MODULE_NAME}ModelFromJson(json);
}

/// Extension to convert model to entity.
extension ${MODULE_NAME}ModelExtension on ${MODULE_NAME}Model {
  /// Converts this model to a domain entity.
  ${MODULE_NAME}Entity toEntity() {
    return ${MODULE_NAME}Entity(
      id: id,
      name: name,
      description: description,
      createdAt: createdAt,
    );
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_model.dart"
}

generate_data_repository() {
    print_info "Generating data repository implementation..."
    
    cat > "${PACKAGE_PATH}/lib/src/data/repositories/${PACKAGE_NAME}_repository_impl.dart" << EOF
import 'package:commons/commons.dart';
import 'package:${PACKAGE_NAME}/src/data/datasources/local/${PACKAGE_NAME}_local_datasource.dart';
import 'package:${PACKAGE_NAME}/src/data/datasources/remote/${PACKAGE_NAME}_remote_datasource.dart';
import 'package:${PACKAGE_NAME}/src/domain/entities/${PACKAGE_NAME}_entity.dart';
import 'package:${PACKAGE_NAME}/src/domain/repositories/${PACKAGE_NAME}_repository.dart';
import 'package:third_parties/data.dart';

/// Repository implementation for ${TITLE_NAME} feature (data layer).
///
/// This implements the [${MODULE_NAME}Repository] interface from the domain layer.
class ${MODULE_NAME}RepositoryImpl implements ${MODULE_NAME}Repository {
  /// Creates a new instance of [${MODULE_NAME}RepositoryImpl].
  ${MODULE_NAME}RepositoryImpl({
    required ${MODULE_NAME}RemoteDataSource remoteDataSource,
    required ${MODULE_NAME}LocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final ${MODULE_NAME}RemoteDataSource _remoteDataSource;
  final ${MODULE_NAME}LocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<${MODULE_NAME}Entity>>> getList() async {
    try {
      final models = await _remoteDataSource.getList();
      final entities = models.map((model) => model.toEntity()).toList();
      
      // Cache the data
      await _localDataSource.saveList(models);
      
      return Right(entities);
    } catch (e) {
      AppLogger.error('[${MODULE_NAME}Repository] Error getting list', e);
      
      // Fallback to cache
      try {
        final cachedModels = await _localDataSource.getList();
        final entities = cachedModels.map((model) => model.toEntity()).toList();
        return Right(entities);
      } catch (cacheError) {
        return Left(CacheFailure(message: cacheError.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, ${MODULE_NAME}Entity>> getDetail(String id) async {
    try {
      final model = await _remoteDataSource.getDetail(id);
      await _localDataSource.saveDetail(model);
      return Right(model.toEntity());
    } catch (e) {
      AppLogger.error('[${MODULE_NAME}Repository] Error getting detail', e);
      
      // Fallback to cache
      try {
        final cachedModel = await _localDataSource.getDetail(id);
        return Right(cachedModel.toEntity());
      } catch (cacheError) {
        return Left(CacheFailure(message: cacheError.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, bool>> create(${MODULE_NAME}Entity entity) async {
    try {
      await _remoteDataSource.create(entity);
      return const Right(true);
    } catch (e) {
      AppLogger.error('[${MODULE_NAME}Repository] Error creating item', e);
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_repository_impl.dart"
}

generate_remote_datasource() {
    print_info "Generating remote datasource..."
    
    cat > "${PACKAGE_PATH}/lib/src/data/datasources/remote/${PACKAGE_NAME}_remote_datasource.dart" << EOF
import 'package:${PACKAGE_NAME}/src/data/models/${PACKAGE_NAME}_model.dart';
import 'package:${PACKAGE_NAME}/src/domain/entities/${PACKAGE_NAME}_entity.dart';

/// Remote data source for ${TITLE_NAME} feature.
///
/// Handles API calls for ${PACKAGE_NAME} operations.
abstract class ${MODULE_NAME}RemoteDataSource {
  /// Get list of ${PACKAGE_NAME} items from API.
  Future<List<${MODULE_NAME}Model>> getList();

  /// Get ${PACKAGE_NAME} detail by ID from API.
  Future<${MODULE_NAME}Model> getDetail(String id);

  /// Create a new ${PACKAGE_NAME} item via API.
  Future<void> create(${MODULE_NAME}Entity entity);
}

/// Implementation of [${MODULE_NAME}RemoteDataSource].
class ${MODULE_NAME}RemoteDataSourceImpl implements ${MODULE_NAME}RemoteDataSource {
  /// Creates a new instance of [${MODULE_NAME}RemoteDataSourceImpl].
  ${MODULE_NAME}RemoteDataSourceImpl({
    // TODO: Add API client dependency
  });

  @override
  Future<List<${MODULE_NAME}Model>> getList() async {
    // TODO: Implement API call
    throw UnimplementedError('API call not implemented yet');
  }

  @override
  Future<${MODULE_NAME}Model> getDetail(String id) async {
    // TODO: Implement API call
    throw UnimplementedError('API call not implemented yet');
  }

  @override
  Future<void> create(${MODULE_NAME}Entity entity) async {
    // TODO: Implement API call
    throw UnimplementedError('API call not implemented yet');
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_remote_datasource.dart"
}

generate_local_datasource() {
    print_info "Generating local datasource..."
    
    cat > "${PACKAGE_PATH}/lib/src/data/datasources/local/${PACKAGE_NAME}_local_datasource.dart" << EOF
import 'package:${PACKAGE_NAME}/src/data/models/${PACKAGE_NAME}_model.dart';

/// Local data source for ${TITLE_NAME} feature.
///
/// Handles local database operations for ${PACKAGE_NAME}.
abstract class ${MODULE_NAME}LocalDataSource {
  /// Get list of ${PACKAGE_NAME} items from local database.
  Future<List<${MODULE_NAME}Model>> getList();

  /// Get ${PACKAGE_NAME} detail by ID from local database.
  Future<${MODULE_NAME}Model> getDetail(String id);

  /// Save list of ${PACKAGE_NAME} items to local database.
  Future<void> saveList(List<${MODULE_NAME}Model> models);

  /// Save ${PACKAGE_NAME} detail to local database.
  Future<void> saveDetail(${MODULE_NAME}Model model);
}

/// Implementation of [${MODULE_NAME}LocalDataSource].
class ${MODULE_NAME}LocalDataSourceImpl implements ${MODULE_NAME}LocalDataSource {
  /// Creates a new instance of [${MODULE_NAME}LocalDataSourceImpl].
  ${MODULE_NAME}LocalDataSourceImpl({
    // TODO: Add database dependency
  });

  @override
  Future<List<${MODULE_NAME}Model>> getList() async {
    // TODO: Implement database query
    throw UnimplementedError('Database query not implemented yet');
  }

  @override
  Future<${MODULE_NAME}Model> getDetail(String id) async {
    // TODO: Implement database query
    throw UnimplementedError('Database query not implemented yet');
  }

  @override
  Future<void> saveList(List<${MODULE_NAME}Model> models) async {
    // TODO: Implement database insert/update
    throw UnimplementedError('Database operation not implemented yet');
  }

  @override
  Future<void> saveDetail(${MODULE_NAME}Model model) async {
    // TODO: Implement database insert/update
    throw UnimplementedError('Database operation not implemented yet');
  }
}
EOF
    
    print_success "Generated ${PACKAGE_NAME}_local_datasource.dart"
}

generate_barrel_file() {
    print_info "Generating barrel file..."
    
    cat > "${PACKAGE_PATH}/lib/${PACKAGE_NAME}.dart" << EOF
/// ${TITLE_NAME} Module
///
/// ${PACKAGE_DESCRIPTION}
library ${PACKAGE_NAME};

// ============================================================================
// LOCALE EXPORTS
// ============================================================================
export 'src/locale/${PACKAGE_NAME}_resolver.dart';

// ============================================================================
// ROUTER EXPORTS
// ============================================================================
export 'src/router/${PACKAGE_NAME}_route_paths.dart';
export 'src/router/${PACKAGE_NAME}_router.dart';
EOF
    
    print_success "Generated ${PACKAGE_NAME}.dart (barrel file)"
}

generate_analysis_options() {
    print_info "Generating analysis_options.yaml..."
    
    cat > "${PACKAGE_PATH}/analysis_options.yaml" << EOF
include: package:flutter_lints/flutter.yaml

analyzer:
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"
  
  errors:
    invalid_annotation_target: ignore

linter:
  rules:
    - prefer_const_constructors
    - prefer_const_literals_to_create_immutables
    - avoid_print
EOF
    
    print_success "Generated analysis_options.yaml"
}

generate_build_yaml() {
    print_info "Generating build.yaml..."
    
    cat > "${PACKAGE_PATH}/build.yaml" << EOF
targets:
  \$default:
    builders:
      slang_build_runner:
        enabled: true
        options:
          base_locale: en
          fallback_strategy: base_locale
          input_directory: lib/src/locale/translations
          output_directory: lib/src/locale/translations
EOF
    
    print_success "Generated build.yaml"
}

generate_readme() {
    print_info "Generating README.md..."
    
    cat > "${PACKAGE_PATH}/README.md" << EOF
# ${PACKAGE_NAME}

${PACKAGE_DESCRIPTION}

## Features

- TODO: List main features

## Usage

\`\`\`dart
// TODO: Add usage examples
\`\`\`

## Structure

\`\`\`
lib/
├── ${PACKAGE_NAME}.dart          # Public API
└── src/
    ├── locale/                   # Translations
    ├── router/                   # Routing
    └── pages/                    # UI screens
\`\`\`

## Development

### Generate Code

\`\`\`bash
cd modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}
flutter pub run build_runner build --delete-conflicting-outputs
\`\`\`

### Run Tests

\`\`\`bash
flutter test
\`\`\`
EOF
    
    print_success "Generated README.md"
}

generate_all_files() {
    print_header "Generating Module Files"
    
    generate_pubspec
    generate_module_resolver
    generate_router
    generate_route_paths
    generate_translations
    generate_barrel_file
    generate_analysis_options
    generate_build_yaml
    generate_readme
    
    echo ""
}

# ==============================================================================
# Workspace Integration Functions
# ==============================================================================

update_workspace_pubspec() {
    print_header "Updating Workspace Configuration"
    
    PUBSPEC_PATH="${PROJECT_ROOT}/pubspec.yaml"
    NEW_PACKAGE_ENTRY="  - modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
    
    # Check if package is already in workspace
    if grep -q "modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}" "$PUBSPEC_PATH"; then
        print_warning "Package already exists in workspace configuration"
        return
    fi

    # Find the line number of the last "modules/" entry
    LAST_LINE=$(grep -n "  - modules/" "$PUBSPEC_PATH" | tail -1 | cut -d: -f1)
    
    if [ -n "$LAST_LINE" ]; then
        # Insert after the last entry
        sed -i.bak "${LAST_LINE}a\\
${NEW_PACKAGE_ENTRY}
" "$PUBSPEC_PATH"
        rm "${PUBSPEC_PATH}.bak"
        print_success "Added package to workspace configuration"
    else
        # Append to workspace section
        sed -i.bak "/^workspace:/a\\
${NEW_PACKAGE_ENTRY}
" "$PUBSPEC_PATH"
        rm "${PUBSPEC_PATH}.bak"
        print_success "Added package to workspace configuration"
    fi
    
    echo ""
}

update_app_router() {
    print_header "Updating App Router"

    PUBSPEC_PATH="${PROJECT_ROOT}/modules/utilities/app_routes/pubspec.yaml"
    MODULE_KEY="${PACKAGE_NAME}"
    MODULE_PATH="${REL_PATH_ROOT}/${PACKAGE_SUBDIR}${PACKAGE_NAME}"

    if [ -f "$PUBSPEC_PATH" ]; then
        if grep -q "^[[:space:]]*$MODULE_KEY:" "$PUBSPEC_PATH"; then
            print_warning "$MODULE_KEY already exists in pubspec.yaml"
        else
            THIRD_PARTIES_LINE=$(grep -n "^[[:space:]]*third_parties:" "$PUBSPEC_PATH" | cut -d: -f1)

            if [ -n "$THIRD_PARTIES_LINE" ]; then
                sed -i.bak "${THIRD_PARTIES_LINE}i\\
  ${MODULE_KEY}:\\
    path: ${MODULE_PATH}
" "$PUBSPEC_PATH"

                rm "${PUBSPEC_PATH}.bak"
                print_success "Added $MODULE_KEY above third_parties in pubspec.yaml"
            else
                print_warning "third_parties not found in pubspec.yaml"
            fi
        fi
    else
        print_warning "pubspec.yaml not found, skipping dependency update"
    fi
    
    APP_ROUTER_PATH="${PROJECT_ROOT}/modules/utilities/app_routes/lib/src/app_router.dart"

    if [ ! -f "$APP_ROUTER_PATH" ]; then
        print_warning "app_router.dart not found, skipping router registration"
        return
    fi
    
    # Add import
    IMPORT_LINE="import 'package:${PACKAGE_NAME}/${PACKAGE_NAME}.dart';"
    
    if grep -q "$IMPORT_LINE" "$APP_ROUTER_PATH"; then
        print_warning "Import already exists in app_router.dart"
    else
        # Find the LAST module import line number
        LAST_IMPORT_LINE=$(grep -n "^import 'package:.*_module/.*_module.dart';" "$APP_ROUTER_PATH" | tail -1 | cut -d: -f1)
        
        if [ -n "$LAST_IMPORT_LINE" ]; then
            # Insert after the last module import
            sed -i.bak "${LAST_IMPORT_LINE}a\\
$IMPORT_LINE
" "$APP_ROUTER_PATH"
            rm "${APP_ROUTER_PATH}.bak"
            print_success "Added import to app_router.dart"
        else
            print_warning "Could not find module imports in app_router.dart"
        fi
    fi
    
    # Add router registration
    ROUTER_LINE="            ...${MODULE_NAME}Router.routes(),"
    
    if grep -q "$ROUTER_LINE" "$APP_ROUTER_PATH"; then
        print_warning "Router already registered in app_router.dart"
    else
        # Find the line with "...ProfileRouter.routes()" and add after it
        LAST_ROUTER_LINE=$(grep -n "...ProfileRouter.routes()," "$APP_ROUTER_PATH" | tail -1 | cut -d: -f1)
        
        if [ -n "$LAST_ROUTER_LINE" ]; then
            sed -i.bak "${LAST_ROUTER_LINE}a\\
$ROUTER_LINE
" "$APP_ROUTER_PATH"
            rm "${APP_ROUTER_PATH}.bak"
            print_success "Added router registration to app_router.dart"
        else
            print_warning "Could not find PondRouter in app_router.dart"
        fi
    fi
    
    print_info "Please review app_router.dart and adjust router placement if needed"
    echo ""
}

# ==============================================================================
# Post-Generation Functions
# ==============================================================================

run_melos_bootstrap() {
    print_header "Running Melos Bootstrap"
    
    cd "$PROJECT_ROOT"
    
    if ! command -v melos &> /dev/null; then
        print_error "Melos not found. Please install melos first."
        print_info "Run: dart pub global activate melos"
        return 1
    fi
    
    print_info "Running: melos bootstrap"
    melos bootstrap
    
    print_success "Melos bootstrap completed"
    echo ""
}

run_code_generation() {
    print_header "Running Code Generation"
    
    cd "$PACKAGE_PATH"
    
    # First, generate translations with slang
    print_info "Step 1: Generating translations with slang..."
    if dart run slang 2>/dev/null; then
        print_success "Slang generation completed"
    else
        print_warning "Slang generation skipped (no translations yet)"
    fi
    
    # Then, run full build_runner for riverpod and other generators
    print_info "Step 2: Running build_runner for code generation..."
    flutter pub run build_runner build --delete-conflicting-outputs
    
    print_success "Code generation completed"
    echo ""
}

# ==============================================================================
# Main Execution
# ==============================================================================

main() {
    clear
    print_header "Flutter Module Generator - Basecode Mobile"
    echo ""
    print_info "This script will generate a new Flutter module with:"
    print_info "  ✓ Complete directory structure"
    print_info "  ✓ Locale setup with module resolver"
    print_info "  ✓ Router configuration"
    print_info "  ✓ Translation files (en/id)"
    print_info "  ✓ Automatic melos integration"
    echo ""
    
    # Step 1: Gather user input
    select_package_type
    input_package_name
    input_package_description
    confirm_generation
    
    # Step 2: Create directory structure
    create_directory_structure
    
    # Step 3: Generate all files
    generate_all_files
    
    # Step 4: Update workspace configuration
    update_workspace_pubspec
    
    # Step 5: Update app router
    update_app_router
    
    # Step 6: Run melos bootstrap
    run_melos_bootstrap
    
    # Step 7: Run code generation
    run_code_generation
    
    # Success message
    print_header "Module Generation Complete!"
    echo ""
    print_success "Module '${PACKAGE_NAME}' has been created successfully!"
    echo ""
    print_info "Next steps:"
    print_info "  1. Review generated files in: modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
    print_info "  2. Implement your screens in: lib/src/pages/screens/"
    print_info "  3. Update router in: lib/src/router/${PACKAGE_NAME}_router.dart"
    print_info "  4. Add translations in: lib/src/locale/translations/"
    print_info "  5. Review app_router.dart registration"
    echo ""
    print_info "To regenerate code after changes:"
    print_info "  cd modules/${PACKAGE_SUBDIR}${PACKAGE_NAME}"
    print_info "  flutter pub run build_runner build --delete-conflicting-outputs"
    echo ""
}

# Run main function
main
