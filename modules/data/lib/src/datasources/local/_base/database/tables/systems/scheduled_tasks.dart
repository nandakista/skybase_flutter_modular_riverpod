part of 'package:data/src/datasources/local/_base/database/app_database.dart';

/// Table for scheduled tasks in the offline-first scheduler.
///
/// This table stores tasks that need to be retried when the device
/// comes back online. Tasks are created when API calls fail and
/// automatically retried with exponential backoff.
@DataClassName('ScheduledTaskEntity')
class ScheduledTasks extends Table {
  /// Unique task identifier (UUID)
  TextColumn get id => text()();

  /// Type of task (labRequest, harvestSimulation, etc.)
  TextColumn get taskType => text()();

  /// JSON payload containing task data
  TextColumn get payload => text()();

  /// User ID who created the task (for session validation)
  TextColumn get userId => text()();

  /// When the task was created
  DateTimeColumn get createdAt => dateTime()();

  /// Number of retry attempts made
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();

  /// When the next retry should be attempted
  DateTimeColumn get nextRetryAt => dateTime()();

  /// Last error message (for debugging)
  TextColumn get lastError => text().nullable()();

  /// Flag to indicate task is being force-synced (prevents scheduler worker pickup)
  BoolColumn get isForceSynced =>
      boolean().withDefault(const Constant(false))();

  /// Last attempt timestamp (for monitoring and debugging)
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();

  /// Flag indicating if task is currently being executed.
  ///
  /// Set to true when:
  /// - Scheduler worker starts executing task
  /// - Manual retry (retryTaskImmediately) starts executing task
  /// - Force sync all starts executing task
  ///
  /// Set to false when:
  /// - Task completes successfully (deleted from table)
  /// - Task fails (markTaskAsFailed)
  /// - App startup cleanup (cleanupOrphanedExecutingFlags)
  ///
  /// This enables real-time loading indicators in UI.
  BoolColumn get isExecuting => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
