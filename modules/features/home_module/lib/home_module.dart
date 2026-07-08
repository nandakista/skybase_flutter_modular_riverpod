/// Home Module
///
/// Provides home dashboard, farm/pond selection, and context management
/// for the QCSHARP Mobile application.
///
/// ## Features
/// - Home dashboard with summary statistics
/// - Farm selection and management
/// - Pond list display with filtering
/// - Banner carousel
/// - Input data quick actions
/// - Master data synchronization
///
/// ## Public API
///
/// ### Router
/// - [HomeRouter] - Module route definitions
/// - [HomeRoutePaths] - Route path constants
///
/// ### Providers
/// - [homeProvider] - Main home data provider
/// - [farmListNotifierProvider] - Farm selection state management
/// - [masterDataSyncProvider] - Master data synchronization
///
/// ### Entities
/// - [FarmSelectionState] - Farm selection context (used by other modules)
/// - [PondListData] - Pond list data
/// - [HomeData] - Complete home screen data
///
/// ### Screens
/// - [HomeScreen] - Main dashboard screen
library home_module;

// ========================================
// DOMAIN - Public API
// ========================================

// ========================================
// LOCALE - Public API
// ========================================
export 'src/locale/home_module_resolver.dart';

// ========================================
// PRESENTATION - Public API
// ========================================

// Screens
export 'src/pages/home_page.dart';
export 'src/router/home_route_paths.dart';
// ========================================
// ROUTER - Public API
// ========================================
export 'src/router/home_router.dart';
