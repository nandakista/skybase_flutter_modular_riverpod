import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/data.dart';

class HomeRemoteDataSourceMock implements HomeRemoteDataSource {
  @override
  Future<Either<Failure, List<BrandTypeModel>>> getBrandTypes({
    required int page,
    required int perPage,
    String? query,
  }) {
    // TODO: implement getGithubUsers
    throw UnimplementedError();
  }
}
