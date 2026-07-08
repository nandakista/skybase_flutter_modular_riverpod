part of 'package:data/src/datasources/local/_base/database/app_database.dart';

/// Table for tracking sync worker execution history.
///
/// This table records each time the background sync worker runs,
/// including metrics about tasks processed and success/failure status.
/// Used to determine "last successful sync time" for UI display.
@DataClassName('SyncExecutionLog')
class SyncExecutionLogs extends Table {
  /// Auto-incrementing primary key
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get executedAt => dateTime()();
  IntColumn get tasksProcessed => integer()();
  IntColumn get tasksSucceeded => integer()();
  IntColumn get tasksFailed => integer()();
  BoolColumn get workerSuccess => boolean()();
  TextColumn get errorMessage => text().nullable()();
}
