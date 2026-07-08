import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/third_parties.dart';

abstract interface class MdGeneralLocalDatasource {
  Future<Either<Failure, bool>> clearMasterData();
}

class MdGeneralLocalDatasourceImpl implements MdGeneralLocalDatasource {
  const MdGeneralLocalDatasourceImpl({required this.database});

  final String _tag = '[MdGeneralLocalDatasourceImpl]';
  final AppDatabase database;

  @override
  Future<Either<Failure, bool>> clearMasterData() async {
    try {
      bool allCleared = true;

      await database.transaction(() async {
        final List<TableInfo<Table, dynamic>> tables = [
          database.mdBrands,
          // Add others master data tables
        ];

        for (final table in tables) {
          await database.delete(table).go();
        }

        /// Verify all tables AFTER deletion
        for (final table in tables) {
          final count = await database
              .select(table)
              .get()
              .then((rows) => rows.length);
          if (count > 0) {
            allCleared = false;
          }
        }
      });

      AppLogger.info('$_tag Clear Successfully $allCleared');

      return Right(allCleared);
    } catch (e) {
      AppLogger.error('$_tag Error clear all master data: $e');
      return Left(
        UnknownFailure(message: 'Failed to clear all master data: $e'),
      );
    }
  }
}
