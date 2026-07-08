import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:master_data/src/data/datasources/remote/master_data_endpoints.dart';
import 'package:master_data/src/data/models/brand_type/md_brand_model.dart';
import 'package:third_parties/data.dart';

import 'md_brand_remote_datasource.dart';

class MdBrandRemoteDatasourceImpl implements MdUnitRemoteDatasource {
  final String _tag = '[MdUnitRemoteDatasourceImpl]';

  MdBrandRemoteDatasourceImpl({required Dio dio}) : _dio = dio;
  final Dio _dio;

  @override
  Future<Either<Failure, List<MdBrandModel>>> getBrands() async {
    try {
      final response = await _dio.get(MasterDataEndpoints.brands);
      final result = response.data['data'];
      final units = (result as List)
          .map(
            (json) => MdBrandModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
      return Right(units);
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed load brands Data: $e, $stackTrace');
      return Left(ErrorMapper.mapException(e));
    }
  }
}
