part of '../../app_database.dart';

@DataClassName('MasterDataBrand')
class MdBrands extends Table {
  @override
  String get tableName => 'master_data_brands';

  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get isActive => integer()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}
