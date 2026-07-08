import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:master_data/src/data/datasources/local/brands/md_brand_local_datasource.dart';
import 'package:master_data/src/data/datasources/remote/brands/md_brand_remote_datasource.dart';
import 'package:master_data/src/data/models/brand_type/md_brand_model.dart';
import 'package:master_data/src/domain/entities/brand/md_brand_entity.dart';
import 'package:master_data/src/domain/repositories/brand/md_brand_repository.dart';
import 'package:third_parties/data.dart';

class MdBrandRepositoryImpl implements MdBrandRepository {
  const MdBrandRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.connectivityService,
  });

  final MdUnitRemoteDatasource remoteDataSource;
  final MdUnitLocalDatasource localDataSource;
  final ConnectivityService connectivityService;

  @override
  Future<Either<Failure, DataResult<List<MdBrandEntity>>>> getBrands({
    DataSource? source,
  }) async {
    final result = await const SynchronizeAndCache<List<MdBrandModel>>()
        .getFromNetwork(() => remoteDataSource.getBrands())
        .getFromCache(() => localDataSource.getBrands())
        .saveToCache((data) => localDataSource.saveBrands(data))
        .setSource(source)
        .setFetchPolicy(FetchPolicy.offlineFirst)
        .withConnectivity(connectivityService)
        .execute();

    return result.map((dataResult) {
      final entities = dataResult.data
          .map((model) => model.toEntity())
          .toList();
      return DataResult(data: entities, source: dataResult.source);
    });
  }

  @override
  Future<Either<Failure, bool>> hasBrandLocalData() async {
    final result = await localDataSource.hasBrandData();
    return result;
  }
}
