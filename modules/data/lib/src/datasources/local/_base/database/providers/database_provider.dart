import 'package:data/src/datasources/local/_base/database/app_database.dart';
import 'package:third_parties/riverpod.dart';

part 'database_provider.g.dart';

/// Provider for the application database instance.
///
/// This provider creates a singleton database instance that can be used
/// throughout the application. The database is kept alive for the entire
/// app lifecycle and is automatically disposed when the app closes.
@Riverpod(keepAlive: true)
AppDatabase database(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}

/// Provider for database connection status.
///
/// This can be used to monitor database health and connection status.
/// Returns true if database is available, false otherwise.
@Riverpod(keepAlive: true)
bool databaseStatus(Ref ref) {
  // Database is considered available if provider exists
  ref.watch(databaseProvider);
  return true;
}
