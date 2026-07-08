import 'package:commons/commons.dart';
import 'package:master_data/src/data/datasources/local/general/md_general_local_datasource.dart';
import 'package:master_data/src/domain/repositories/general/md_general_local_repository.dart';
import 'package:third_parties/third_parties.dart';

class MdGeneralRepositoryImpl implements MdGeneralRepository {
  const MdGeneralRepositoryImpl({required this.localDataSource});

  final MdGeneralLocalDatasource localDataSource;

  @override
  Future<Either<Failure, bool>> clearMasterData() async {
    return await localDataSource.clearMasterData();
  }
}
