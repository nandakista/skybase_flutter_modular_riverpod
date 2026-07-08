part of 'package:data/src/datasources/local/_base/database/app_database.dart';

/// Migrations tracking table.
@DataClassName('Migration')
class Migrations extends Table {
  @override
  String get tableName => 'migrations';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get timestamp => integer()();
  TextColumn get name => text()();
}
