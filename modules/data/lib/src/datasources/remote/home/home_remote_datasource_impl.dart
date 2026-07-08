import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:data/src/datasources/remote/_base/models/api_response_wrapper.dart';
import 'package:data/src/datasources/remote/endpoints.dart';
import 'package:third_parties/data.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<Either<Failure, List<BrandTypeModel>>> getBrandTypes({
    required int page,
    required int perPage,
    String? query,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      final response = await _dio.get(
        Endpoints.brandTypes,
        queryParameters: {
          'name': query,
          'page': page,
          'per_page': perPage,
        }.removeNullAndEmpty,
      );

      final result = (ApiResponse.fromJson(response.data).data as List)
          .map((data) => BrandTypeModel.fromJson(data))
          .toList()
          .cast<BrandTypeModel>();

      return Right(result);
    } catch (e) {
      return Left(ErrorMapper.mapException(e));
    }
  }
}
