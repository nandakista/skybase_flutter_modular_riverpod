import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl({required HomeRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<BrandTypeEntity>>> getBrandTypes({
    required int page,
    required int perPage,
    String? query,
  }) async {
    final result = await _remoteDataSource.getBrandTypes(
      page: page,
      perPage: perPage,
      query: query,
    );
    return result.fold(
      (failure) => Left(failure),
      (models) => Right(models.map((e) => e.toEntity()).toList()),
    );
  }
}
