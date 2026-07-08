import 'package:commons/commons.dart';
import 'package:master_data/src/domain/entities/brand/md_brand_entity.dart';
import 'package:data/data.dart';
import 'package:master_data/src/domain/repositories/brand/md_brand_repository.dart';
import 'package:third_parties/data.dart';

class GetMdBrandsUsecase {
  const GetMdBrandsUsecase(this.repository);

  final MdBrandRepository repository;

  Future<Either<Failure, DataResult<List<MdBrandEntity>>>> call({
    DataSource? source,
  }) {
    return repository.getBrands(source: source);
  }
}
