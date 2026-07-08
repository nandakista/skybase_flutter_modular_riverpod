import 'package:commons/commons.dart';
import 'package:master_data/src/data/models/brand_type/md_brand_model.dart';
import 'package:third_parties/data.dart';

abstract interface class MdUnitRemoteDatasource {
  Future<Either<Failure, List<MdBrandModel>>> getBrands();
}
