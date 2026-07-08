import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:master_data/src/data/models/brand_type/md_brand_model.dart';
import 'package:third_parties/third_parties.dart';

abstract interface class MdUnitLocalDatasource {
  Future<Either<Failure, List<MdBrandModel>>> getBrands({
    int? limit,
    int? offset,
  });
  Future<Either<Failure, void>> saveBrands(List<MdBrandModel> brands);

  Future<Either<Failure, bool>> hasBrandData();
}

class MdBrandLocalDatasourceImpl implements MdUnitLocalDatasource {
  const MdBrandLocalDatasourceImpl({required this.database});

  final String _tag = '[MdUnitLocalDatasourceImpl]';
  final AppDatabase database;

  @override
  Future<Either<Failure, List<MdBrandModel>>> getBrands({
    int? limit,
    int? offset,
  }) async {
    try {
      AppLogger.debug('$_tag Fetching brands from local database');

      final query = database.select(database.mdBrands);
      if (limit != null) {
        query.limit(limit, offset: offset);
      }

      final brands = await query.get();
      final models = brands.map((brandType) {
        return MdBrandModel(
          id: brandType.id,
          name: brandType.name,
          updatedAt: DateTime.parse(brandType.updatedAt).toLocal(),
          createdAt: DateTime.parse(brandType.createdAt).toLocal(),
          isActive: brandType.isActive,
        );
      }).toList();

      AppLogger.debug(
        '$_tag Retrieved ${models.length} brands from local database',
      );

      return Right(models);
    } catch (e) {
      AppLogger.error('$_tag Error fetching brands: $e');
      return Left(UnknownFailure(message: 'Failed to fetch brands: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> saveBrands(List<MdBrandModel> brands) async {
    try {
      AppLogger.debug('$_tag Saving ${brands.length} brands to local database');
      await database.delete(database.mdBrands).go();
      await database.transaction(() async {
        for (final brand in brands) {
          final unitCompanion = MdBrandsCompanion(
            id: Value(brand.id ?? 0),
            name: Value(brand.name.toString()),
            isActive: Value(brand.isActive ?? 0),
            createdAt: Value(brand.createdAt!.toIso8601String()),
            updatedAt: Value(brand.updatedAt!.toIso8601String()),
          );

          await database.mdBrands.insertOne(
            unitCompanion,
            onConflict: DoUpdate(
              (old) => unitCompanion,
              target: [database.mdBrands.id],
            ),
          );
        }
      });
      AppLogger.info('$_tag Successfully saved ${brands.length} brands');
      return const Right(null);
    } catch (e) {
      AppLogger.error('$_tag Error saving brands: $e');
      return Left(UnknownFailure(message: 'Failed to save brands: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> hasBrandData() async {
    try {
      final query = database.select(database.mdBrands)..limit(1);
      final result = await query.get();
      final exists = result.isNotEmpty;
      AppLogger.debug('$_tag Data exists: $exists');
      return Right(exists);
    } catch (e) {
      AppLogger.error('$_tag Error checking data: $e');
      return Left(UnknownFailure(message: 'Failed to check data: $e'));
    }
  }
}
