import 'package:data/data.dart';
import 'package:commons/commons.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/third_parties.dart';

part 'home_repository.g.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<BrandTypeEntity>>> getBrandTypes({
    required int page,
    required int perPage,
    String? query,
  });
}

@Riverpod(keepAlive: true)
HomeRepository homeRepository(Ref ref) {
  final remoteDataSource = ref.watch(homeRemoteDataSourceProvider);
  return HomeRepositoryImpl(remoteDataSource: remoteDataSource);
}