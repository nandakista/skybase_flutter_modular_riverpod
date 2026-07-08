import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:master_data/master_data.dart';
import 'package:third_parties/third_parties.dart';

abstract interface class MdBrandRepository {
  Future<Either<Failure, DataResult<List<MdBrandEntity>>>> getBrands({
    DataSource? source,
  });

  Future<Either<Failure, bool>> hasBrandLocalData();
}
