/// Data layer infrastructure for QCSHARP application.
///
/// Provides database, HTTP client, storage, and repository implementations.
///
/// This package implements contracts defined in the domain layer.
library data;

// Database
export 'src/datasources/local/_base/database/app_database.dart';
// Providers
export 'src/datasources/local/_base/database/providers/database_provider.dart';
export 'src/datasources/local/_base/secure_storage/secure_storage_provider.dart';
export 'src/datasources/local/_base/secure_storage/secure_storage_service.dart';
export 'src/datasources/local/_base/storage/app_storage_provider.dart'; // Exports: secureStorageProvider, sharedPreferencesProvider, appStorageServiceProvider
export 'src/datasources/local/_base/storage/app_storage_service.dart';
// HTTP Client
export 'src/datasources/remote/_base/dio_client.dart';
export 'src/datasources/remote/_base/error_mapper.dart';
export 'src/datasources/remote/_base/models/data_result.dart';
export 'src/datasources/remote/_base/offline_first_list.dart';
export 'src/datasources/remote/_base/providers/dio_provider.dart'; // Exports: appConfigProvider, dioClientProvider, dioProvider
export 'src/datasources/remote/_base/synchronize_and_cache.dart';
// ============================================================================
// Datasources
// ============================================================================
export 'src/datasources/remote/auth/auth_remote_datasource.dart';
export 'src/datasources/remote/auth/auth_remote_datasource_impl.dart';
export 'src/datasources/remote/auth/auth_remote_datasource_mock.dart';
export 'src/datasources/remote/home/home_remote_datasource.dart';
export 'src/datasources/remote/home/home_remote_datasource_impl.dart';
export 'src/datasources/remote/home/home_remote_datasource_mock.dart';
// ============================================================================
// Models
// ============================================================================
export 'src/models/auth/auth_model.dart';
export 'src/models/auth/verify_otp_model.dart';
export 'src/models/home/brand_type_model.dart';
// ============================================================================
// Repositories
// ============================================================================
export 'src/repositories/auth/auth_repository_impl.dart';
export 'src/repositories/home/home_repository_impl.dart';
