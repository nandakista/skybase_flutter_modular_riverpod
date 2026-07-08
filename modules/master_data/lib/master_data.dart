/// Master Data Package
///
/// Shared domain package providing master reference data (employees, farms, ponds,
/// customers, lab types, units, exchange rates) to all feature modules.
library master_data;

// ============================================================================
// DATA
// ============================================================================
// Entities
export 'src/data/models/brand_type/md_brand_model.dart';
// ============================================================================
// DOMAIN
// ============================================================================
// Entities
export 'src/domain/entities/brand/md_brand_entity.dart';
// ============================================================================
// SERVICES
// ============================================================================
export 'src/service/master_data_service.dart';