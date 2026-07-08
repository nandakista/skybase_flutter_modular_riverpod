import 'package:data/data.dart';
import 'package:app/core/global_providers/connectivity/connectivity_provider.dart';
import 'package:master_data/master_data.dart';
import 'package:master_data/src/data/datasources/local/general/md_general_local_datasource.dart';
import 'package:master_data/src/data/datasources/local/brands/md_brand_local_datasource.dart';
import 'package:master_data/src/data/datasources/remote/brands/md_brand_remote_datasource_impl.dart';
import 'package:master_data/src/data/datasources/remote/brands/md_brand_remote_datasource_mock.dart';
import 'package:master_data/src/data/repositories/general/md_general_repository_impl.dart';
import 'package:master_data/src/data/repositories/brand/md_brand_repository_impl.dart';
import 'package:commons/commons.dart';
import 'package:master_data/src/domain/usecases/general/clear_all_master_data_usecase.dart';
import 'package:master_data/src/domain/usecases/brand/get_md_brands_usecase.dart';
import 'package:master_data/src/domain/usecases/brand/has_md_brand_local_data_usecase.dart';
import 'package:third_parties/third_parties.dart';

part 'master_data_service.g.dart';

class MasterDataService {
  const MasterDataService({
    required this.clearAllMasterDataUsecase,
    required this.getBrandsUsecase,
    required this.hasMdBrandLocalDataUsecase,
  });

  final ClearAllMasterDataUsecase clearAllMasterDataUsecase;
  final GetMdBrandsUsecase getBrandsUsecase;
  final HasMdBrandLocalDataUsecase hasMdBrandLocalDataUsecase;

  Future<Either<Failure, bool>> clearAllMasterData() {
    return clearAllMasterDataUsecase();
  }

  Future<Either<Failure, DataResult<List<MdBrandEntity>>>> getBrands({
    DataSource? source,
  }) {
    return getBrandsUsecase(source: source);
  }

  Future<Either<Failure, bool>> hasBrandLocalData() {
    return hasMdBrandLocalDataUsecase();
  }
}

/// This provider wires up all dependencies and creates the MasterDataService
/// instance that can be used throughout the application.
///
/// Uses [keepAlive: true] because:
/// - It's a singleton service that should persist for app lifetime
/// - Expensive to recreate (wires up many dependencies)
/// - Used across multiple features
@Riverpod(keepAlive: true)
MasterDataService masterDataService(Ref ref) {
  final dio = ref.watch(dioProvider);
  final database = ref.watch(databaseProvider);
  final connectivity = ref.watch(connectivityServiceProvider);
  final config = ref.watch(appConfigProvider);

  /// ----------------------------------
  /// DATA SOURCES
  /// ----------------------------------
  /// Remote
  final brandRemoteDS = config.useMockApi
      ? MdBrandRemoteDatasourceMock()
      : MdBrandRemoteDatasourceImpl(dio: dio);

  /// Local DataSources
  final generalLocalDS = MdGeneralLocalDatasourceImpl(database: database);
  final brandLocalDS = MdBrandLocalDatasourceImpl(database: database);

  /// ----------------------------------
  /// REPOSITORIES
  /// ----------------------------------
  final generalRepo = MdGeneralRepositoryImpl(localDataSource: generalLocalDS);
  final brandRepo = MdBrandRepositoryImpl(
    remoteDataSource: brandRemoteDS,
    localDataSource: brandLocalDS,
    connectivityService: connectivity,
  );

  /// ----------------------------------
  /// USE CASES
  /// ----------------------------------
  final clearAllMasterData = ClearAllMasterDataUsecase(generalRepo);

  final getBrands = GetMdBrandsUsecase(brandRepo);
  final hasBrandData = HasMdBrandLocalDataUsecase(brandRepo);

  return MasterDataService(
    clearAllMasterDataUsecase: clearAllMasterData,
    getBrandsUsecase: getBrands,
    hasMdBrandLocalDataUsecase: hasBrandData,
  );
}
