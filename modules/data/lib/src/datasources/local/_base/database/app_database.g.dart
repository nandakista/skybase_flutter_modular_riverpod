// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MigrationsTable extends Migrations
    with p.TableInfo<$MigrationsTable, Migration> {
  @override
  final p.GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MigrationsTable(this.attachedDatabase, [this._alias]);
  static const p.VerificationMeta _idMeta = const p.VerificationMeta('id');
  @override
  late final p.GeneratedColumn<int> id = p.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const p.VerificationMeta _timestampMeta = const p.VerificationMeta(
    'timestamp',
  );
  @override
  late final p.GeneratedColumn<int> timestamp = p.GeneratedColumn<int>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _nameMeta = const p.VerificationMeta('name');
  @override
  late final p.GeneratedColumn<String> name = p.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<p.GeneratedColumn> get $columns => [id, timestamp, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'migrations';
  @override
  p.VerificationContext validateIntegrity(
    p.Insertable<Migration> instance, {
    bool isInserting = false,
  }) {
    final context = p.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<p.GeneratedColumn> get $primaryKey => {id};
  @override
  Migration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Migration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $MigrationsTable createAlias(String alias) {
    return $MigrationsTable(attachedDatabase, alias);
  }
}

class Migration extends p.DataClass implements p.Insertable<Migration> {
  final int id;
  final int timestamp;
  final String name;
  const Migration({
    required this.id,
    required this.timestamp,
    required this.name,
  });
  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    map['id'] = p.Variable<int>(id);
    map['timestamp'] = p.Variable<int>(timestamp);
    map['name'] = p.Variable<String>(name);
    return map;
  }

  MigrationsCompanion toCompanion(bool nullToAbsent) {
    return MigrationsCompanion(
      id: p.Value(id),
      timestamp: p.Value(timestamp),
      name: p.Value(name),
    );
  }

  factory Migration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return Migration(
      id: serializer.fromJson<int>(json['id']),
      timestamp: serializer.fromJson<int>(json['timestamp']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timestamp': serializer.toJson<int>(timestamp),
      'name': serializer.toJson<String>(name),
    };
  }

  Migration copyWith({int? id, int? timestamp, String? name}) => Migration(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    name: name ?? this.name,
  );
  Migration copyWithCompanion(MigrationsCompanion data) {
    return Migration(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Migration(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, timestamp, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Migration &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.name == this.name);
}

class MigrationsCompanion extends p.UpdateCompanion<Migration> {
  final p.Value<int> id;
  final p.Value<int> timestamp;
  final p.Value<String> name;
  const MigrationsCompanion({
    this.id = const p.Value.absent(),
    this.timestamp = const p.Value.absent(),
    this.name = const p.Value.absent(),
  });
  MigrationsCompanion.insert({
    this.id = const p.Value.absent(),
    required int timestamp,
    required String name,
  }) : timestamp = p.Value(timestamp),
       name = p.Value(name);
  static p.Insertable<Migration> custom({
    p.Expression<int>? id,
    p.Expression<int>? timestamp,
    p.Expression<String>? name,
  }) {
    return p.RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (name != null) 'name': name,
    });
  }

  MigrationsCompanion copyWith({
    p.Value<int>? id,
    p.Value<int>? timestamp,
    p.Value<String>? name,
  }) {
    return MigrationsCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    if (id.present) {
      map['id'] = p.Variable<int>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = p.Variable<int>(timestamp.value);
    }
    if (name.present) {
      map['name'] = p.Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MigrationsCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $ScheduledTasksTable extends ScheduledTasks
    with p.TableInfo<$ScheduledTasksTable, ScheduledTaskEntity> {
  @override
  final p.GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledTasksTable(this.attachedDatabase, [this._alias]);
  static const p.VerificationMeta _idMeta = const p.VerificationMeta('id');
  @override
  late final p.GeneratedColumn<String> id = p.GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _taskTypeMeta = const p.VerificationMeta(
    'taskType',
  );
  @override
  late final p.GeneratedColumn<String> taskType = p.GeneratedColumn<String>(
    'task_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _payloadMeta = const p.VerificationMeta(
    'payload',
  );
  @override
  late final p.GeneratedColumn<String> payload = p.GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _userIdMeta = const p.VerificationMeta(
    'userId',
  );
  @override
  late final p.GeneratedColumn<String> userId = p.GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _createdAtMeta = const p.VerificationMeta(
    'createdAt',
  );
  @override
  late final p.GeneratedColumn<DateTime> createdAt =
      p.GeneratedColumn<DateTime>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const p.VerificationMeta _attemptCountMeta = const p.VerificationMeta(
    'attemptCount',
  );
  @override
  late final p.GeneratedColumn<int> attemptCount = p.GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const p.Constant(0),
  );
  static const p.VerificationMeta _nextRetryAtMeta = const p.VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final p.GeneratedColumn<DateTime> nextRetryAt =
      p.GeneratedColumn<DateTime>(
        'next_retry_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const p.VerificationMeta _lastErrorMeta = const p.VerificationMeta(
    'lastError',
  );
  @override
  late final p.GeneratedColumn<String> lastError = p.GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const p.VerificationMeta _isForceSyncedMeta = const p.VerificationMeta(
    'isForceSynced',
  );
  @override
  late final p.GeneratedColumn<bool> isForceSynced = p.GeneratedColumn<bool>(
    'is_force_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_force_synced" IN (0, 1))',
    ),
    defaultValue: const p.Constant(false),
  );
  static const p.VerificationMeta _lastAttemptAtMeta = const p.VerificationMeta(
    'lastAttemptAt',
  );
  @override
  late final p.GeneratedColumn<DateTime> lastAttemptAt =
      p.GeneratedColumn<DateTime>(
        'last_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const p.VerificationMeta _isExecutingMeta = const p.VerificationMeta(
    'isExecuting',
  );
  @override
  late final p.GeneratedColumn<bool> isExecuting = p.GeneratedColumn<bool>(
    'is_executing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_executing" IN (0, 1))',
    ),
    defaultValue: const p.Constant(false),
  );
  @override
  List<p.GeneratedColumn> get $columns => [
    id,
    taskType,
    payload,
    userId,
    createdAt,
    attemptCount,
    nextRetryAt,
    lastError,
    isForceSynced,
    lastAttemptAt,
    isExecuting,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scheduled_tasks';
  @override
  p.VerificationContext validateIntegrity(
    p.Insertable<ScheduledTaskEntity> instance, {
    bool isInserting = false,
  }) {
    final context = p.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(
        _taskTypeMeta,
        taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextRetryAtMeta);
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('is_force_synced')) {
      context.handle(
        _isForceSyncedMeta,
        isForceSynced.isAcceptableOrUnknown(
          data['is_force_synced']!,
          _isForceSyncedMeta,
        ),
      );
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
        _lastAttemptAtMeta,
        lastAttemptAt.isAcceptableOrUnknown(
          data['last_attempt_at']!,
          _lastAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('is_executing')) {
      context.handle(
        _isExecutingMeta,
        isExecuting.isAcceptableOrUnknown(
          data['is_executing']!,
          _isExecutingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<p.GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduledTaskEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledTaskEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_type'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_retry_at'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      isForceSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_force_synced'],
      )!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_attempt_at'],
      ),
      isExecuting: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_executing'],
      )!,
    );
  }

  @override
  $ScheduledTasksTable createAlias(String alias) {
    return $ScheduledTasksTable(attachedDatabase, alias);
  }
}

class ScheduledTaskEntity extends p.DataClass
    implements p.Insertable<ScheduledTaskEntity> {
  /// Unique task identifier (UUID)
  final String id;

  /// Type of task (labRequest, harvestSimulation, etc.)
  final String taskType;

  /// JSON payload containing task data
  final String payload;

  /// User ID who created the task (for session validation)
  final String userId;

  /// When the task was created
  final DateTime createdAt;

  /// Number of retry attempts made
  final int attemptCount;

  /// When the next retry should be attempted
  final DateTime nextRetryAt;

  /// Last error message (for debugging)
  final String? lastError;

  /// Flag to indicate task is being force-synced (prevents scheduler worker pickup)
  final bool isForceSynced;

  /// Last attempt timestamp (for monitoring and debugging)
  final DateTime? lastAttemptAt;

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
  final bool isExecuting;
  const ScheduledTaskEntity({
    required this.id,
    required this.taskType,
    required this.payload,
    required this.userId,
    required this.createdAt,
    required this.attemptCount,
    required this.nextRetryAt,
    this.lastError,
    required this.isForceSynced,
    this.lastAttemptAt,
    required this.isExecuting,
  });
  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    map['id'] = p.Variable<String>(id);
    map['task_type'] = p.Variable<String>(taskType);
    map['payload'] = p.Variable<String>(payload);
    map['user_id'] = p.Variable<String>(userId);
    map['created_at'] = p.Variable<DateTime>(createdAt);
    map['attempt_count'] = p.Variable<int>(attemptCount);
    map['next_retry_at'] = p.Variable<DateTime>(nextRetryAt);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = p.Variable<String>(lastError);
    }
    map['is_force_synced'] = p.Variable<bool>(isForceSynced);
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = p.Variable<DateTime>(lastAttemptAt);
    }
    map['is_executing'] = p.Variable<bool>(isExecuting);
    return map;
  }

  ScheduledTasksCompanion toCompanion(bool nullToAbsent) {
    return ScheduledTasksCompanion(
      id: p.Value(id),
      taskType: p.Value(taskType),
      payload: p.Value(payload),
      userId: p.Value(userId),
      createdAt: p.Value(createdAt),
      attemptCount: p.Value(attemptCount),
      nextRetryAt: p.Value(nextRetryAt),
      lastError: lastError == null && nullToAbsent
          ? const p.Value.absent()
          : p.Value(lastError),
      isForceSynced: p.Value(isForceSynced),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const p.Value.absent()
          : p.Value(lastAttemptAt),
      isExecuting: p.Value(isExecuting),
    );
  }

  factory ScheduledTaskEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return ScheduledTaskEntity(
      id: serializer.fromJson<String>(json['id']),
      taskType: serializer.fromJson<String>(json['taskType']),
      payload: serializer.fromJson<String>(json['payload']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      nextRetryAt: serializer.fromJson<DateTime>(json['nextRetryAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      isForceSynced: serializer.fromJson<bool>(json['isForceSynced']),
      lastAttemptAt: serializer.fromJson<DateTime?>(json['lastAttemptAt']),
      isExecuting: serializer.fromJson<bool>(json['isExecuting']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskType': serializer.toJson<String>(taskType),
      'payload': serializer.toJson<String>(payload),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'nextRetryAt': serializer.toJson<DateTime>(nextRetryAt),
      'lastError': serializer.toJson<String?>(lastError),
      'isForceSynced': serializer.toJson<bool>(isForceSynced),
      'lastAttemptAt': serializer.toJson<DateTime?>(lastAttemptAt),
      'isExecuting': serializer.toJson<bool>(isExecuting),
    };
  }

  ScheduledTaskEntity copyWith({
    String? id,
    String? taskType,
    String? payload,
    String? userId,
    DateTime? createdAt,
    int? attemptCount,
    DateTime? nextRetryAt,
    p.Value<String?> lastError = const p.Value.absent(),
    bool? isForceSynced,
    p.Value<DateTime?> lastAttemptAt = const p.Value.absent(),
    bool? isExecuting,
  }) => ScheduledTaskEntity(
    id: id ?? this.id,
    taskType: taskType ?? this.taskType,
    payload: payload ?? this.payload,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    attemptCount: attemptCount ?? this.attemptCount,
    nextRetryAt: nextRetryAt ?? this.nextRetryAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    isForceSynced: isForceSynced ?? this.isForceSynced,
    lastAttemptAt: lastAttemptAt.present
        ? lastAttemptAt.value
        : this.lastAttemptAt,
    isExecuting: isExecuting ?? this.isExecuting,
  );
  ScheduledTaskEntity copyWithCompanion(ScheduledTasksCompanion data) {
    return ScheduledTaskEntity(
      id: data.id.present ? data.id.value : this.id,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      payload: data.payload.present ? data.payload.value : this.payload,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      isForceSynced: data.isForceSynced.present
          ? data.isForceSynced.value
          : this.isForceSynced,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
      isExecuting: data.isExecuting.present
          ? data.isExecuting.value
          : this.isExecuting,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledTaskEntity(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('payload: $payload, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('isForceSynced: $isForceSynced, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('isExecuting: $isExecuting')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskType,
    payload,
    userId,
    createdAt,
    attemptCount,
    nextRetryAt,
    lastError,
    isForceSynced,
    lastAttemptAt,
    isExecuting,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduledTaskEntity &&
          other.id == this.id &&
          other.taskType == this.taskType &&
          other.payload == this.payload &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.attemptCount == this.attemptCount &&
          other.nextRetryAt == this.nextRetryAt &&
          other.lastError == this.lastError &&
          other.isForceSynced == this.isForceSynced &&
          other.lastAttemptAt == this.lastAttemptAt &&
          other.isExecuting == this.isExecuting);
}

class ScheduledTasksCompanion extends p.UpdateCompanion<ScheduledTaskEntity> {
  final p.Value<String> id;
  final p.Value<String> taskType;
  final p.Value<String> payload;
  final p.Value<String> userId;
  final p.Value<DateTime> createdAt;
  final p.Value<int> attemptCount;
  final p.Value<DateTime> nextRetryAt;
  final p.Value<String?> lastError;
  final p.Value<bool> isForceSynced;
  final p.Value<DateTime?> lastAttemptAt;
  final p.Value<bool> isExecuting;
  final p.Value<int> rowid;
  const ScheduledTasksCompanion({
    this.id = const p.Value.absent(),
    this.taskType = const p.Value.absent(),
    this.payload = const p.Value.absent(),
    this.userId = const p.Value.absent(),
    this.createdAt = const p.Value.absent(),
    this.attemptCount = const p.Value.absent(),
    this.nextRetryAt = const p.Value.absent(),
    this.lastError = const p.Value.absent(),
    this.isForceSynced = const p.Value.absent(),
    this.lastAttemptAt = const p.Value.absent(),
    this.isExecuting = const p.Value.absent(),
    this.rowid = const p.Value.absent(),
  });
  ScheduledTasksCompanion.insert({
    required String id,
    required String taskType,
    required String payload,
    required String userId,
    required DateTime createdAt,
    this.attemptCount = const p.Value.absent(),
    required DateTime nextRetryAt,
    this.lastError = const p.Value.absent(),
    this.isForceSynced = const p.Value.absent(),
    this.lastAttemptAt = const p.Value.absent(),
    this.isExecuting = const p.Value.absent(),
    this.rowid = const p.Value.absent(),
  }) : id = p.Value(id),
       taskType = p.Value(taskType),
       payload = p.Value(payload),
       userId = p.Value(userId),
       createdAt = p.Value(createdAt),
       nextRetryAt = p.Value(nextRetryAt);
  static p.Insertable<ScheduledTaskEntity> custom({
    p.Expression<String>? id,
    p.Expression<String>? taskType,
    p.Expression<String>? payload,
    p.Expression<String>? userId,
    p.Expression<DateTime>? createdAt,
    p.Expression<int>? attemptCount,
    p.Expression<DateTime>? nextRetryAt,
    p.Expression<String>? lastError,
    p.Expression<bool>? isForceSynced,
    p.Expression<DateTime>? lastAttemptAt,
    p.Expression<bool>? isExecuting,
    p.Expression<int>? rowid,
  }) {
    return p.RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskType != null) 'task_type': taskType,
      if (payload != null) 'payload': payload,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (lastError != null) 'last_error': lastError,
      if (isForceSynced != null) 'is_force_synced': isForceSynced,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
      if (isExecuting != null) 'is_executing': isExecuting,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScheduledTasksCompanion copyWith({
    p.Value<String>? id,
    p.Value<String>? taskType,
    p.Value<String>? payload,
    p.Value<String>? userId,
    p.Value<DateTime>? createdAt,
    p.Value<int>? attemptCount,
    p.Value<DateTime>? nextRetryAt,
    p.Value<String?>? lastError,
    p.Value<bool>? isForceSynced,
    p.Value<DateTime?>? lastAttemptAt,
    p.Value<bool>? isExecuting,
    p.Value<int>? rowid,
  }) {
    return ScheduledTasksCompanion(
      id: id ?? this.id,
      taskType: taskType ?? this.taskType,
      payload: payload ?? this.payload,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      attemptCount: attemptCount ?? this.attemptCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      lastError: lastError ?? this.lastError,
      isForceSynced: isForceSynced ?? this.isForceSynced,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      isExecuting: isExecuting ?? this.isExecuting,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    if (id.present) {
      map['id'] = p.Variable<String>(id.value);
    }
    if (taskType.present) {
      map['task_type'] = p.Variable<String>(taskType.value);
    }
    if (payload.present) {
      map['payload'] = p.Variable<String>(payload.value);
    }
    if (userId.present) {
      map['user_id'] = p.Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = p.Variable<DateTime>(createdAt.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = p.Variable<int>(attemptCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = p.Variable<DateTime>(nextRetryAt.value);
    }
    if (lastError.present) {
      map['last_error'] = p.Variable<String>(lastError.value);
    }
    if (isForceSynced.present) {
      map['is_force_synced'] = p.Variable<bool>(isForceSynced.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = p.Variable<DateTime>(lastAttemptAt.value);
    }
    if (isExecuting.present) {
      map['is_executing'] = p.Variable<bool>(isExecuting.value);
    }
    if (rowid.present) {
      map['rowid'] = p.Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledTasksCompanion(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('payload: $payload, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('isForceSynced: $isForceSynced, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('isExecuting: $isExecuting, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncExecutionLogsTable extends SyncExecutionLogs
    with p.TableInfo<$SyncExecutionLogsTable, SyncExecutionLog> {
  @override
  final p.GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncExecutionLogsTable(this.attachedDatabase, [this._alias]);
  static const p.VerificationMeta _idMeta = const p.VerificationMeta('id');
  @override
  late final p.GeneratedColumn<int> id = p.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const p.VerificationMeta _executedAtMeta = const p.VerificationMeta(
    'executedAt',
  );
  @override
  late final p.GeneratedColumn<DateTime> executedAt =
      p.GeneratedColumn<DateTime>(
        'executed_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const p.VerificationMeta _tasksProcessedMeta =
      const p.VerificationMeta('tasksProcessed');
  @override
  late final p.GeneratedColumn<int> tasksProcessed = p.GeneratedColumn<int>(
    'tasks_processed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _tasksSucceededMeta =
      const p.VerificationMeta('tasksSucceeded');
  @override
  late final p.GeneratedColumn<int> tasksSucceeded = p.GeneratedColumn<int>(
    'tasks_succeeded',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _tasksFailedMeta = const p.VerificationMeta(
    'tasksFailed',
  );
  @override
  late final p.GeneratedColumn<int> tasksFailed = p.GeneratedColumn<int>(
    'tasks_failed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _workerSuccessMeta = const p.VerificationMeta(
    'workerSuccess',
  );
  @override
  late final p.GeneratedColumn<bool> workerSuccess = p.GeneratedColumn<bool>(
    'worker_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("worker_success" IN (0, 1))',
    ),
  );
  static const p.VerificationMeta _errorMessageMeta = const p.VerificationMeta(
    'errorMessage',
  );
  @override
  late final p.GeneratedColumn<String> errorMessage = p.GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<p.GeneratedColumn> get $columns => [
    id,
    executedAt,
    tasksProcessed,
    tasksSucceeded,
    tasksFailed,
    workerSuccess,
    errorMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_execution_logs';
  @override
  p.VerificationContext validateIntegrity(
    p.Insertable<SyncExecutionLog> instance, {
    bool isInserting = false,
  }) {
    final context = p.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('executed_at')) {
      context.handle(
        _executedAtMeta,
        executedAt.isAcceptableOrUnknown(data['executed_at']!, _executedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_executedAtMeta);
    }
    if (data.containsKey('tasks_processed')) {
      context.handle(
        _tasksProcessedMeta,
        tasksProcessed.isAcceptableOrUnknown(
          data['tasks_processed']!,
          _tasksProcessedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tasksProcessedMeta);
    }
    if (data.containsKey('tasks_succeeded')) {
      context.handle(
        _tasksSucceededMeta,
        tasksSucceeded.isAcceptableOrUnknown(
          data['tasks_succeeded']!,
          _tasksSucceededMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tasksSucceededMeta);
    }
    if (data.containsKey('tasks_failed')) {
      context.handle(
        _tasksFailedMeta,
        tasksFailed.isAcceptableOrUnknown(
          data['tasks_failed']!,
          _tasksFailedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tasksFailedMeta);
    }
    if (data.containsKey('worker_success')) {
      context.handle(
        _workerSuccessMeta,
        workerSuccess.isAcceptableOrUnknown(
          data['worker_success']!,
          _workerSuccessMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workerSuccessMeta);
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<p.GeneratedColumn> get $primaryKey => {id};
  @override
  SyncExecutionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncExecutionLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      executedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}executed_at'],
      )!,
      tasksProcessed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tasks_processed'],
      )!,
      tasksSucceeded: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tasks_succeeded'],
      )!,
      tasksFailed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tasks_failed'],
      )!,
      workerSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}worker_success'],
      )!,
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
    );
  }

  @override
  $SyncExecutionLogsTable createAlias(String alias) {
    return $SyncExecutionLogsTable(attachedDatabase, alias);
  }
}

class SyncExecutionLog extends p.DataClass
    implements p.Insertable<SyncExecutionLog> {
  /// Auto-incrementing primary key
  final int id;
  final DateTime executedAt;
  final int tasksProcessed;
  final int tasksSucceeded;
  final int tasksFailed;
  final bool workerSuccess;
  final String? errorMessage;
  const SyncExecutionLog({
    required this.id,
    required this.executedAt,
    required this.tasksProcessed,
    required this.tasksSucceeded,
    required this.tasksFailed,
    required this.workerSuccess,
    this.errorMessage,
  });
  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    map['id'] = p.Variable<int>(id);
    map['executed_at'] = p.Variable<DateTime>(executedAt);
    map['tasks_processed'] = p.Variable<int>(tasksProcessed);
    map['tasks_succeeded'] = p.Variable<int>(tasksSucceeded);
    map['tasks_failed'] = p.Variable<int>(tasksFailed);
    map['worker_success'] = p.Variable<bool>(workerSuccess);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = p.Variable<String>(errorMessage);
    }
    return map;
  }

  SyncExecutionLogsCompanion toCompanion(bool nullToAbsent) {
    return SyncExecutionLogsCompanion(
      id: p.Value(id),
      executedAt: p.Value(executedAt),
      tasksProcessed: p.Value(tasksProcessed),
      tasksSucceeded: p.Value(tasksSucceeded),
      tasksFailed: p.Value(tasksFailed),
      workerSuccess: p.Value(workerSuccess),
      errorMessage: errorMessage == null && nullToAbsent
          ? const p.Value.absent()
          : p.Value(errorMessage),
    );
  }

  factory SyncExecutionLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return SyncExecutionLog(
      id: serializer.fromJson<int>(json['id']),
      executedAt: serializer.fromJson<DateTime>(json['executedAt']),
      tasksProcessed: serializer.fromJson<int>(json['tasksProcessed']),
      tasksSucceeded: serializer.fromJson<int>(json['tasksSucceeded']),
      tasksFailed: serializer.fromJson<int>(json['tasksFailed']),
      workerSuccess: serializer.fromJson<bool>(json['workerSuccess']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'executedAt': serializer.toJson<DateTime>(executedAt),
      'tasksProcessed': serializer.toJson<int>(tasksProcessed),
      'tasksSucceeded': serializer.toJson<int>(tasksSucceeded),
      'tasksFailed': serializer.toJson<int>(tasksFailed),
      'workerSuccess': serializer.toJson<bool>(workerSuccess),
      'errorMessage': serializer.toJson<String?>(errorMessage),
    };
  }

  SyncExecutionLog copyWith({
    int? id,
    DateTime? executedAt,
    int? tasksProcessed,
    int? tasksSucceeded,
    int? tasksFailed,
    bool? workerSuccess,
    p.Value<String?> errorMessage = const p.Value.absent(),
  }) => SyncExecutionLog(
    id: id ?? this.id,
    executedAt: executedAt ?? this.executedAt,
    tasksProcessed: tasksProcessed ?? this.tasksProcessed,
    tasksSucceeded: tasksSucceeded ?? this.tasksSucceeded,
    tasksFailed: tasksFailed ?? this.tasksFailed,
    workerSuccess: workerSuccess ?? this.workerSuccess,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
  );
  SyncExecutionLog copyWithCompanion(SyncExecutionLogsCompanion data) {
    return SyncExecutionLog(
      id: data.id.present ? data.id.value : this.id,
      executedAt: data.executedAt.present
          ? data.executedAt.value
          : this.executedAt,
      tasksProcessed: data.tasksProcessed.present
          ? data.tasksProcessed.value
          : this.tasksProcessed,
      tasksSucceeded: data.tasksSucceeded.present
          ? data.tasksSucceeded.value
          : this.tasksSucceeded,
      tasksFailed: data.tasksFailed.present
          ? data.tasksFailed.value
          : this.tasksFailed,
      workerSuccess: data.workerSuccess.present
          ? data.workerSuccess.value
          : this.workerSuccess,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncExecutionLog(')
          ..write('id: $id, ')
          ..write('executedAt: $executedAt, ')
          ..write('tasksProcessed: $tasksProcessed, ')
          ..write('tasksSucceeded: $tasksSucceeded, ')
          ..write('tasksFailed: $tasksFailed, ')
          ..write('workerSuccess: $workerSuccess, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    executedAt,
    tasksProcessed,
    tasksSucceeded,
    tasksFailed,
    workerSuccess,
    errorMessage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncExecutionLog &&
          other.id == this.id &&
          other.executedAt == this.executedAt &&
          other.tasksProcessed == this.tasksProcessed &&
          other.tasksSucceeded == this.tasksSucceeded &&
          other.tasksFailed == this.tasksFailed &&
          other.workerSuccess == this.workerSuccess &&
          other.errorMessage == this.errorMessage);
}

class SyncExecutionLogsCompanion extends p.UpdateCompanion<SyncExecutionLog> {
  final p.Value<int> id;
  final p.Value<DateTime> executedAt;
  final p.Value<int> tasksProcessed;
  final p.Value<int> tasksSucceeded;
  final p.Value<int> tasksFailed;
  final p.Value<bool> workerSuccess;
  final p.Value<String?> errorMessage;
  const SyncExecutionLogsCompanion({
    this.id = const p.Value.absent(),
    this.executedAt = const p.Value.absent(),
    this.tasksProcessed = const p.Value.absent(),
    this.tasksSucceeded = const p.Value.absent(),
    this.tasksFailed = const p.Value.absent(),
    this.workerSuccess = const p.Value.absent(),
    this.errorMessage = const p.Value.absent(),
  });
  SyncExecutionLogsCompanion.insert({
    this.id = const p.Value.absent(),
    required DateTime executedAt,
    required int tasksProcessed,
    required int tasksSucceeded,
    required int tasksFailed,
    required bool workerSuccess,
    this.errorMessage = const p.Value.absent(),
  }) : executedAt = p.Value(executedAt),
       tasksProcessed = p.Value(tasksProcessed),
       tasksSucceeded = p.Value(tasksSucceeded),
       tasksFailed = p.Value(tasksFailed),
       workerSuccess = p.Value(workerSuccess);
  static p.Insertable<SyncExecutionLog> custom({
    p.Expression<int>? id,
    p.Expression<DateTime>? executedAt,
    p.Expression<int>? tasksProcessed,
    p.Expression<int>? tasksSucceeded,
    p.Expression<int>? tasksFailed,
    p.Expression<bool>? workerSuccess,
    p.Expression<String>? errorMessage,
  }) {
    return p.RawValuesInsertable({
      if (id != null) 'id': id,
      if (executedAt != null) 'executed_at': executedAt,
      if (tasksProcessed != null) 'tasks_processed': tasksProcessed,
      if (tasksSucceeded != null) 'tasks_succeeded': tasksSucceeded,
      if (tasksFailed != null) 'tasks_failed': tasksFailed,
      if (workerSuccess != null) 'worker_success': workerSuccess,
      if (errorMessage != null) 'error_message': errorMessage,
    });
  }

  SyncExecutionLogsCompanion copyWith({
    p.Value<int>? id,
    p.Value<DateTime>? executedAt,
    p.Value<int>? tasksProcessed,
    p.Value<int>? tasksSucceeded,
    p.Value<int>? tasksFailed,
    p.Value<bool>? workerSuccess,
    p.Value<String?>? errorMessage,
  }) {
    return SyncExecutionLogsCompanion(
      id: id ?? this.id,
      executedAt: executedAt ?? this.executedAt,
      tasksProcessed: tasksProcessed ?? this.tasksProcessed,
      tasksSucceeded: tasksSucceeded ?? this.tasksSucceeded,
      tasksFailed: tasksFailed ?? this.tasksFailed,
      workerSuccess: workerSuccess ?? this.workerSuccess,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    if (id.present) {
      map['id'] = p.Variable<int>(id.value);
    }
    if (executedAt.present) {
      map['executed_at'] = p.Variable<DateTime>(executedAt.value);
    }
    if (tasksProcessed.present) {
      map['tasks_processed'] = p.Variable<int>(tasksProcessed.value);
    }
    if (tasksSucceeded.present) {
      map['tasks_succeeded'] = p.Variable<int>(tasksSucceeded.value);
    }
    if (tasksFailed.present) {
      map['tasks_failed'] = p.Variable<int>(tasksFailed.value);
    }
    if (workerSuccess.present) {
      map['worker_success'] = p.Variable<bool>(workerSuccess.value);
    }
    if (errorMessage.present) {
      map['error_message'] = p.Variable<String>(errorMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncExecutionLogsCompanion(')
          ..write('id: $id, ')
          ..write('executedAt: $executedAt, ')
          ..write('tasksProcessed: $tasksProcessed, ')
          ..write('tasksSucceeded: $tasksSucceeded, ')
          ..write('tasksFailed: $tasksFailed, ')
          ..write('workerSuccess: $workerSuccess, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }
}

class $MdBrandsTable extends MdBrands
    with p.TableInfo<$MdBrandsTable, MasterDataBrand> {
  @override
  final p.GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MdBrandsTable(this.attachedDatabase, [this._alias]);
  static const p.VerificationMeta _idMeta = const p.VerificationMeta('id');
  @override
  late final p.GeneratedColumn<int> id = p.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const p.VerificationMeta _nameMeta = const p.VerificationMeta('name');
  @override
  late final p.GeneratedColumn<String> name = p.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _isActiveMeta = const p.VerificationMeta(
    'isActive',
  );
  @override
  late final p.GeneratedColumn<int> isActive = p.GeneratedColumn<int>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _createdAtMeta = const p.VerificationMeta(
    'createdAt',
  );
  @override
  late final p.GeneratedColumn<String> createdAt = p.GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const p.VerificationMeta _updatedAtMeta = const p.VerificationMeta(
    'updatedAt',
  );
  @override
  late final p.GeneratedColumn<String> updatedAt = p.GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<p.GeneratedColumn> get $columns => [
    id,
    name,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'master_data_brands';
  @override
  p.VerificationContext validateIntegrity(
    p.Insertable<MasterDataBrand> instance, {
    bool isInserting = false,
  }) {
    final context = p.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<p.GeneratedColumn> get $primaryKey => {id};
  @override
  MasterDataBrand map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterDataBrand(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MdBrandsTable createAlias(String alias) {
    return $MdBrandsTable(attachedDatabase, alias);
  }
}

class MasterDataBrand extends p.DataClass
    implements p.Insertable<MasterDataBrand> {
  final int id;
  final String name;
  final int isActive;
  final String createdAt;
  final String updatedAt;
  const MasterDataBrand({
    required this.id,
    required this.name,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    map['id'] = p.Variable<int>(id);
    map['name'] = p.Variable<String>(name);
    map['is_active'] = p.Variable<int>(isActive);
    map['created_at'] = p.Variable<String>(createdAt);
    map['updated_at'] = p.Variable<String>(updatedAt);
    return map;
  }

  MdBrandsCompanion toCompanion(bool nullToAbsent) {
    return MdBrandsCompanion(
      id: p.Value(id),
      name: p.Value(name),
      isActive: p.Value(isActive),
      createdAt: p.Value(createdAt),
      updatedAt: p.Value(updatedAt),
    );
  }

  factory MasterDataBrand.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return MasterDataBrand(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<int>(json['isActive']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= p.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<int>(isActive),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  MasterDataBrand copyWith({
    int? id,
    String? name,
    int? isActive,
    String? createdAt,
    String? updatedAt,
  }) => MasterDataBrand(
    id: id ?? this.id,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MasterDataBrand copyWithCompanion(MdBrandsCompanion data) {
    return MasterDataBrand(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterDataBrand(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isActive, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterDataBrand &&
          other.id == this.id &&
          other.name == this.name &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MdBrandsCompanion extends p.UpdateCompanion<MasterDataBrand> {
  final p.Value<int> id;
  final p.Value<String> name;
  final p.Value<int> isActive;
  final p.Value<String> createdAt;
  final p.Value<String> updatedAt;
  const MdBrandsCompanion({
    this.id = const p.Value.absent(),
    this.name = const p.Value.absent(),
    this.isActive = const p.Value.absent(),
    this.createdAt = const p.Value.absent(),
    this.updatedAt = const p.Value.absent(),
  });
  MdBrandsCompanion.insert({
    this.id = const p.Value.absent(),
    required String name,
    required int isActive,
    required String createdAt,
    required String updatedAt,
  }) : name = p.Value(name),
       isActive = p.Value(isActive),
       createdAt = p.Value(createdAt),
       updatedAt = p.Value(updatedAt);
  static p.Insertable<MasterDataBrand> custom({
    p.Expression<int>? id,
    p.Expression<String>? name,
    p.Expression<int>? isActive,
    p.Expression<String>? createdAt,
    p.Expression<String>? updatedAt,
  }) {
    return p.RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MdBrandsCompanion copyWith({
    p.Value<int>? id,
    p.Value<String>? name,
    p.Value<int>? isActive,
    p.Value<String>? createdAt,
    p.Value<String>? updatedAt,
  }) {
    return MdBrandsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, p.Expression> toColumns(bool nullToAbsent) {
    final map = <String, p.Expression>{};
    if (id.present) {
      map['id'] = p.Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = p.Variable<String>(name.value);
    }
    if (isActive.present) {
      map['is_active'] = p.Variable<int>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = p.Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = p.Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MdBrandsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends p.GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MigrationsTable migrations = $MigrationsTable(this);
  late final $ScheduledTasksTable scheduledTasks = $ScheduledTasksTable(this);
  late final $SyncExecutionLogsTable syncExecutionLogs =
      $SyncExecutionLogsTable(this);
  late final $MdBrandsTable mdBrands = $MdBrandsTable(this);
  @override
  Iterable<p.TableInfo<p.Table, Object?>> get allTables =>
      allSchemaEntities.whereType<p.TableInfo<p.Table, Object?>>();
  @override
  List<p.DatabaseSchemaEntity> get allSchemaEntities => [
    migrations,
    scheduledTasks,
    syncExecutionLogs,
    mdBrands,
  ];
}

typedef $$MigrationsTableCreateCompanionBuilder =
    MigrationsCompanion Function({
      p.Value<int> id,
      required int timestamp,
      required String name,
    });
typedef $$MigrationsTableUpdateCompanionBuilder =
    MigrationsCompanion Function({
      p.Value<int> id,
      p.Value<int> timestamp,
      p.Value<String> name,
    });

class $$MigrationsTableFilterComposer
    extends p.Composer<_$AppDatabase, $MigrationsTable> {
  $$MigrationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => p.ColumnFilters(column),
  );
}

class $$MigrationsTableOrderingComposer
    extends p.Composer<_$AppDatabase, $MigrationsTable> {
  $$MigrationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => p.ColumnOrderings(column),
  );
}

class $$MigrationsTableAnnotationComposer
    extends p.Composer<_$AppDatabase, $MigrationsTable> {
  $$MigrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  p.GeneratedColumn<int> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  p.GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$MigrationsTableTableManager
    extends
        p.RootTableManager<
          _$AppDatabase,
          $MigrationsTable,
          Migration,
          $$MigrationsTableFilterComposer,
          $$MigrationsTableOrderingComposer,
          $$MigrationsTableAnnotationComposer,
          $$MigrationsTableCreateCompanionBuilder,
          $$MigrationsTableUpdateCompanionBuilder,
          (
            Migration,
            p.BaseReferences<_$AppDatabase, $MigrationsTable, Migration>,
          ),
          Migration,
          p.PrefetchHooks Function()
        > {
  $$MigrationsTableTableManager(_$AppDatabase db, $MigrationsTable table)
    : super(
        p.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MigrationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MigrationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MigrationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                p.Value<int> timestamp = const p.Value.absent(),
                p.Value<String> name = const p.Value.absent(),
              }) =>
                  MigrationsCompanion(id: id, timestamp: timestamp, name: name),
          createCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                required int timestamp,
                required String name,
              }) => MigrationsCompanion.insert(
                id: id,
                timestamp: timestamp,
                name: name,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), p.BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MigrationsTableProcessedTableManager =
    p.ProcessedTableManager<
      _$AppDatabase,
      $MigrationsTable,
      Migration,
      $$MigrationsTableFilterComposer,
      $$MigrationsTableOrderingComposer,
      $$MigrationsTableAnnotationComposer,
      $$MigrationsTableCreateCompanionBuilder,
      $$MigrationsTableUpdateCompanionBuilder,
      (Migration, p.BaseReferences<_$AppDatabase, $MigrationsTable, Migration>),
      Migration,
      p.PrefetchHooks Function()
    >;
typedef $$ScheduledTasksTableCreateCompanionBuilder =
    ScheduledTasksCompanion Function({
      required String id,
      required String taskType,
      required String payload,
      required String userId,
      required DateTime createdAt,
      p.Value<int> attemptCount,
      required DateTime nextRetryAt,
      p.Value<String?> lastError,
      p.Value<bool> isForceSynced,
      p.Value<DateTime?> lastAttemptAt,
      p.Value<bool> isExecuting,
      p.Value<int> rowid,
    });
typedef $$ScheduledTasksTableUpdateCompanionBuilder =
    ScheduledTasksCompanion Function({
      p.Value<String> id,
      p.Value<String> taskType,
      p.Value<String> payload,
      p.Value<String> userId,
      p.Value<DateTime> createdAt,
      p.Value<int> attemptCount,
      p.Value<DateTime> nextRetryAt,
      p.Value<String?> lastError,
      p.Value<bool> isForceSynced,
      p.Value<DateTime?> lastAttemptAt,
      p.Value<bool> isExecuting,
      p.Value<int> rowid,
    });

class $$ScheduledTasksTableFilterComposer
    extends p.Composer<_$AppDatabase, $ScheduledTasksTable> {
  $$ScheduledTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<bool> get isForceSynced => $composableBuilder(
    column: $table.isForceSynced,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<bool> get isExecuting => $composableBuilder(
    column: $table.isExecuting,
    builder: (column) => p.ColumnFilters(column),
  );
}

class $$ScheduledTasksTableOrderingComposer
    extends p.Composer<_$AppDatabase, $ScheduledTasksTable> {
  $$ScheduledTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<bool> get isForceSynced => $composableBuilder(
    column: $table.isForceSynced,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<bool> get isExecuting => $composableBuilder(
    column: $table.isExecuting,
    builder: (column) => p.ColumnOrderings(column),
  );
}

class $$ScheduledTasksTableAnnotationComposer
    extends p.Composer<_$AppDatabase, $ScheduledTasksTable> {
  $$ScheduledTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  p.GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  p.GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  p.GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  p.GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  p.GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  p.GeneratedColumn<DateTime> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  p.GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  p.GeneratedColumn<bool> get isForceSynced => $composableBuilder(
    column: $table.isForceSynced,
    builder: (column) => column,
  );

  p.GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => column,
  );

  p.GeneratedColumn<bool> get isExecuting => $composableBuilder(
    column: $table.isExecuting,
    builder: (column) => column,
  );
}

class $$ScheduledTasksTableTableManager
    extends
        p.RootTableManager<
          _$AppDatabase,
          $ScheduledTasksTable,
          ScheduledTaskEntity,
          $$ScheduledTasksTableFilterComposer,
          $$ScheduledTasksTableOrderingComposer,
          $$ScheduledTasksTableAnnotationComposer,
          $$ScheduledTasksTableCreateCompanionBuilder,
          $$ScheduledTasksTableUpdateCompanionBuilder,
          (
            ScheduledTaskEntity,
            p.BaseReferences<
              _$AppDatabase,
              $ScheduledTasksTable,
              ScheduledTaskEntity
            >,
          ),
          ScheduledTaskEntity,
          p.PrefetchHooks Function()
        > {
  $$ScheduledTasksTableTableManager(
    _$AppDatabase db,
    $ScheduledTasksTable table,
  ) : super(
        p.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScheduledTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScheduledTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                p.Value<String> id = const p.Value.absent(),
                p.Value<String> taskType = const p.Value.absent(),
                p.Value<String> payload = const p.Value.absent(),
                p.Value<String> userId = const p.Value.absent(),
                p.Value<DateTime> createdAt = const p.Value.absent(),
                p.Value<int> attemptCount = const p.Value.absent(),
                p.Value<DateTime> nextRetryAt = const p.Value.absent(),
                p.Value<String?> lastError = const p.Value.absent(),
                p.Value<bool> isForceSynced = const p.Value.absent(),
                p.Value<DateTime?> lastAttemptAt = const p.Value.absent(),
                p.Value<bool> isExecuting = const p.Value.absent(),
                p.Value<int> rowid = const p.Value.absent(),
              }) => ScheduledTasksCompanion(
                id: id,
                taskType: taskType,
                payload: payload,
                userId: userId,
                createdAt: createdAt,
                attemptCount: attemptCount,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                isForceSynced: isForceSynced,
                lastAttemptAt: lastAttemptAt,
                isExecuting: isExecuting,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskType,
                required String payload,
                required String userId,
                required DateTime createdAt,
                p.Value<int> attemptCount = const p.Value.absent(),
                required DateTime nextRetryAt,
                p.Value<String?> lastError = const p.Value.absent(),
                p.Value<bool> isForceSynced = const p.Value.absent(),
                p.Value<DateTime?> lastAttemptAt = const p.Value.absent(),
                p.Value<bool> isExecuting = const p.Value.absent(),
                p.Value<int> rowid = const p.Value.absent(),
              }) => ScheduledTasksCompanion.insert(
                id: id,
                taskType: taskType,
                payload: payload,
                userId: userId,
                createdAt: createdAt,
                attemptCount: attemptCount,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                isForceSynced: isForceSynced,
                lastAttemptAt: lastAttemptAt,
                isExecuting: isExecuting,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), p.BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScheduledTasksTableProcessedTableManager =
    p.ProcessedTableManager<
      _$AppDatabase,
      $ScheduledTasksTable,
      ScheduledTaskEntity,
      $$ScheduledTasksTableFilterComposer,
      $$ScheduledTasksTableOrderingComposer,
      $$ScheduledTasksTableAnnotationComposer,
      $$ScheduledTasksTableCreateCompanionBuilder,
      $$ScheduledTasksTableUpdateCompanionBuilder,
      (
        ScheduledTaskEntity,
        p.BaseReferences<
          _$AppDatabase,
          $ScheduledTasksTable,
          ScheduledTaskEntity
        >,
      ),
      ScheduledTaskEntity,
      p.PrefetchHooks Function()
    >;
typedef $$SyncExecutionLogsTableCreateCompanionBuilder =
    SyncExecutionLogsCompanion Function({
      p.Value<int> id,
      required DateTime executedAt,
      required int tasksProcessed,
      required int tasksSucceeded,
      required int tasksFailed,
      required bool workerSuccess,
      p.Value<String?> errorMessage,
    });
typedef $$SyncExecutionLogsTableUpdateCompanionBuilder =
    SyncExecutionLogsCompanion Function({
      p.Value<int> id,
      p.Value<DateTime> executedAt,
      p.Value<int> tasksProcessed,
      p.Value<int> tasksSucceeded,
      p.Value<int> tasksFailed,
      p.Value<bool> workerSuccess,
      p.Value<String?> errorMessage,
    });

class $$SyncExecutionLogsTableFilterComposer
    extends p.Composer<_$AppDatabase, $SyncExecutionLogsTable> {
  $$SyncExecutionLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get tasksProcessed => $composableBuilder(
    column: $table.tasksProcessed,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get tasksSucceeded => $composableBuilder(
    column: $table.tasksSucceeded,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get tasksFailed => $composableBuilder(
    column: $table.tasksFailed,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<bool> get workerSuccess => $composableBuilder(
    column: $table.workerSuccess,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => p.ColumnFilters(column),
  );
}

class $$SyncExecutionLogsTableOrderingComposer
    extends p.Composer<_$AppDatabase, $SyncExecutionLogsTable> {
  $$SyncExecutionLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get tasksProcessed => $composableBuilder(
    column: $table.tasksProcessed,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get tasksSucceeded => $composableBuilder(
    column: $table.tasksSucceeded,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get tasksFailed => $composableBuilder(
    column: $table.tasksFailed,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<bool> get workerSuccess => $composableBuilder(
    column: $table.workerSuccess,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => p.ColumnOrderings(column),
  );
}

class $$SyncExecutionLogsTableAnnotationComposer
    extends p.Composer<_$AppDatabase, $SyncExecutionLogsTable> {
  $$SyncExecutionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  p.GeneratedColumn<DateTime> get executedAt => $composableBuilder(
    column: $table.executedAt,
    builder: (column) => column,
  );

  p.GeneratedColumn<int> get tasksProcessed => $composableBuilder(
    column: $table.tasksProcessed,
    builder: (column) => column,
  );

  p.GeneratedColumn<int> get tasksSucceeded => $composableBuilder(
    column: $table.tasksSucceeded,
    builder: (column) => column,
  );

  p.GeneratedColumn<int> get tasksFailed => $composableBuilder(
    column: $table.tasksFailed,
    builder: (column) => column,
  );

  p.GeneratedColumn<bool> get workerSuccess => $composableBuilder(
    column: $table.workerSuccess,
    builder: (column) => column,
  );

  p.GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );
}

class $$SyncExecutionLogsTableTableManager
    extends
        p.RootTableManager<
          _$AppDatabase,
          $SyncExecutionLogsTable,
          SyncExecutionLog,
          $$SyncExecutionLogsTableFilterComposer,
          $$SyncExecutionLogsTableOrderingComposer,
          $$SyncExecutionLogsTableAnnotationComposer,
          $$SyncExecutionLogsTableCreateCompanionBuilder,
          $$SyncExecutionLogsTableUpdateCompanionBuilder,
          (
            SyncExecutionLog,
            p.BaseReferences<
              _$AppDatabase,
              $SyncExecutionLogsTable,
              SyncExecutionLog
            >,
          ),
          SyncExecutionLog,
          p.PrefetchHooks Function()
        > {
  $$SyncExecutionLogsTableTableManager(
    _$AppDatabase db,
    $SyncExecutionLogsTable table,
  ) : super(
        p.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncExecutionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncExecutionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncExecutionLogsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                p.Value<DateTime> executedAt = const p.Value.absent(),
                p.Value<int> tasksProcessed = const p.Value.absent(),
                p.Value<int> tasksSucceeded = const p.Value.absent(),
                p.Value<int> tasksFailed = const p.Value.absent(),
                p.Value<bool> workerSuccess = const p.Value.absent(),
                p.Value<String?> errorMessage = const p.Value.absent(),
              }) => SyncExecutionLogsCompanion(
                id: id,
                executedAt: executedAt,
                tasksProcessed: tasksProcessed,
                tasksSucceeded: tasksSucceeded,
                tasksFailed: tasksFailed,
                workerSuccess: workerSuccess,
                errorMessage: errorMessage,
              ),
          createCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                required DateTime executedAt,
                required int tasksProcessed,
                required int tasksSucceeded,
                required int tasksFailed,
                required bool workerSuccess,
                p.Value<String?> errorMessage = const p.Value.absent(),
              }) => SyncExecutionLogsCompanion.insert(
                id: id,
                executedAt: executedAt,
                tasksProcessed: tasksProcessed,
                tasksSucceeded: tasksSucceeded,
                tasksFailed: tasksFailed,
                workerSuccess: workerSuccess,
                errorMessage: errorMessage,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), p.BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncExecutionLogsTableProcessedTableManager =
    p.ProcessedTableManager<
      _$AppDatabase,
      $SyncExecutionLogsTable,
      SyncExecutionLog,
      $$SyncExecutionLogsTableFilterComposer,
      $$SyncExecutionLogsTableOrderingComposer,
      $$SyncExecutionLogsTableAnnotationComposer,
      $$SyncExecutionLogsTableCreateCompanionBuilder,
      $$SyncExecutionLogsTableUpdateCompanionBuilder,
      (
        SyncExecutionLog,
        p.BaseReferences<
          _$AppDatabase,
          $SyncExecutionLogsTable,
          SyncExecutionLog
        >,
      ),
      SyncExecutionLog,
      p.PrefetchHooks Function()
    >;
typedef $$MdBrandsTableCreateCompanionBuilder =
    MdBrandsCompanion Function({
      p.Value<int> id,
      required String name,
      required int isActive,
      required String createdAt,
      required String updatedAt,
    });
typedef $$MdBrandsTableUpdateCompanionBuilder =
    MdBrandsCompanion Function({
      p.Value<int> id,
      p.Value<String> name,
      p.Value<int> isActive,
      p.Value<String> createdAt,
      p.Value<String> updatedAt,
    });

class $$MdBrandsTableFilterComposer
    extends p.Composer<_$AppDatabase, $MdBrandsTable> {
  $$MdBrandsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => p.ColumnFilters(column),
  );

  p.ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => p.ColumnFilters(column),
  );
}

class $$MdBrandsTableOrderingComposer
    extends p.Composer<_$AppDatabase, $MdBrandsTable> {
  $$MdBrandsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<int> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => p.ColumnOrderings(column),
  );

  p.ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => p.ColumnOrderings(column),
  );
}

class $$MdBrandsTableAnnotationComposer
    extends p.Composer<_$AppDatabase, $MdBrandsTable> {
  $$MdBrandsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  p.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  p.GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  p.GeneratedColumn<int> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  p.GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  p.GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MdBrandsTableTableManager
    extends
        p.RootTableManager<
          _$AppDatabase,
          $MdBrandsTable,
          MasterDataBrand,
          $$MdBrandsTableFilterComposer,
          $$MdBrandsTableOrderingComposer,
          $$MdBrandsTableAnnotationComposer,
          $$MdBrandsTableCreateCompanionBuilder,
          $$MdBrandsTableUpdateCompanionBuilder,
          (
            MasterDataBrand,
            p.BaseReferences<_$AppDatabase, $MdBrandsTable, MasterDataBrand>,
          ),
          MasterDataBrand,
          p.PrefetchHooks Function()
        > {
  $$MdBrandsTableTableManager(_$AppDatabase db, $MdBrandsTable table)
    : super(
        p.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MdBrandsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MdBrandsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MdBrandsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                p.Value<String> name = const p.Value.absent(),
                p.Value<int> isActive = const p.Value.absent(),
                p.Value<String> createdAt = const p.Value.absent(),
                p.Value<String> updatedAt = const p.Value.absent(),
              }) => MdBrandsCompanion(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                p.Value<int> id = const p.Value.absent(),
                required String name,
                required int isActive,
                required String createdAt,
                required String updatedAt,
              }) => MdBrandsCompanion.insert(
                id: id,
                name: name,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), p.BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MdBrandsTableProcessedTableManager =
    p.ProcessedTableManager<
      _$AppDatabase,
      $MdBrandsTable,
      MasterDataBrand,
      $$MdBrandsTableFilterComposer,
      $$MdBrandsTableOrderingComposer,
      $$MdBrandsTableAnnotationComposer,
      $$MdBrandsTableCreateCompanionBuilder,
      $$MdBrandsTableUpdateCompanionBuilder,
      (
        MasterDataBrand,
        p.BaseReferences<_$AppDatabase, $MdBrandsTable, MasterDataBrand>,
      ),
      MasterDataBrand,
      p.PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MigrationsTableTableManager get migrations =>
      $$MigrationsTableTableManager(_db, _db.migrations);
  $$ScheduledTasksTableTableManager get scheduledTasks =>
      $$ScheduledTasksTableTableManager(_db, _db.scheduledTasks);
  $$SyncExecutionLogsTableTableManager get syncExecutionLogs =>
      $$SyncExecutionLogsTableTableManager(_db, _db.syncExecutionLogs);
  $$MdBrandsTableTableManager get mdBrands =>
      $$MdBrandsTableTableManager(_db, _db.mdBrands);
}
