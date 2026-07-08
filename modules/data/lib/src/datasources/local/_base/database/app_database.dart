// ignore_for_file: experimental_member_use

import 'dart:io';

import 'package:third_parties/third_parties.dart' as p;
import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

import 'app_database_constant.dart';

part 'app_database.g.dart';
// Master Tables
part 'tables/master_data/md_brands.dart';
// System tables
part 'tables/systems/migrations.dart';
part 'tables/systems/scheduled_tasks.dart';
part 'tables/systems/sync_execution_logs.dart';
// View SQL definitions
part 'views/database_views.dart';

@DriftDatabase(
  tables: [
    // Migration Tracking (1 table)
    Migrations,
    // Scheduler (2 tables)
    ScheduledTasks,
    SyncExecutionLogs,
    // Master Data Tables
    MdBrands,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      AppLogger.info('Database tables created');
    },
    onUpgrade: (m, from, to) async {
      AppLogger.info('Upgrading database from version $from to $to');
    },
    beforeOpen: (details) async {
      // Create views after tables are created
      for (final viewSql in DatabaseViews.allViews) {
        await customStatement(viewSql);
      }
      AppLogger.info('Database views created');
    },
  );

  /// Close database connection.
  @override
  Future<void> close() {
    AppLogger.info('Closing database connection');
    return super.close();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppDatabaseConstant.databaseName));

    AppLogger.info('Opening database at: ${file.path}');

    return NativeDatabase.createInBackground(
      file,
      setup: (database) {
        // Enable WAL (Write-Ahead Logging) mode for better concurrency
        // This allows multiple readers and one writer to access the database simultaneously
        // without blocking each other, preventing "database is locked" errors
        database.execute('PRAGMA journal_mode=WAL');

        // Set busy timeout to 5 seconds
        // If the database is locked, SQLite will retry for up to 5 seconds
        // before throwing a "database is locked" error
        database.execute('PRAGMA busy_timeout=5000');

        AppLogger.info('Database configured with WAL mode and 5s busy timeout');
      },
    );
  });
}
