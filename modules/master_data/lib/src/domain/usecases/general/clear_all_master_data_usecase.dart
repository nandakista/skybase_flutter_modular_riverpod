import 'package:commons/commons.dart';
import 'package:master_data/src/domain/repositories/general/md_general_local_repository.dart';
import 'package:third_parties/data.dart';

class ClearAllMasterDataUsecase {
  const ClearAllMasterDataUsecase(this.repository);

  final MdGeneralRepository repository;

  Future<Either<Failure, bool>> call() {
    return repository.clearMasterData();
  }
}
