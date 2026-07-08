import 'package:commons/commons.dart';
import 'package:master_data/src/domain/repositories/brand/md_brand_repository.dart';
import 'package:third_parties/data.dart';

class HasMdBrandLocalDataUsecase {
  const HasMdBrandLocalDataUsecase(this.repository);

  final MdBrandRepository repository;

  Future<Either<Failure, bool>> call() {
    return repository.hasBrandLocalData();
  }
}