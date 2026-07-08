/// Business domain layer for application.
///
/// Contains pure business entities and repository contracts.
///
/// This package follows clean architecture principles with minimal dependencies.
library domain;

// ============================================================================
// Entities
// ============================================================================
export 'src/entities/auth/auth_entity.dart';
export 'src/entities/auth/verify_otp_entity.dart';
export 'src/entities/home/brand_type_entity.dart';
// ============================================================================
// Repositories
// ============================================================================
export 'src/repositories/auth/auth_repository.dart';
export 'src/repositories/home/home_repository.dart';
// ============================================================================
// Use Cases
// ============================================================================
export 'src/usecases/auth/login/login_usecase.dart';
export 'src/usecases/auth/send_otp/send_otp_usecase.dart';
export 'src/usecases/auth/verify_otp/verify_otp_usecase.dart';
export 'src/usecases/home/get_brand_types_usecase.dart';
