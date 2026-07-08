import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/riverpod.dart';

part 'home_remote_datasource.g.dart';

abstract interface class HomeRemoteDataSource {
  Future<Either<Failure, List<BrandTypeModel>>> getBrandTypes({
    required int page,
    required int perPage,
    String? query,
  });
}

@Riverpod(keepAlive: true)
HomeRemoteDataSource homeRemoteDataSource(Ref ref) {
  final config = ref.watch(appConfigProvider);
  final dio = ref.watch(dioProvider);

  if (config.useMockApi) {
    return HomeRemoteDataSourceMock();
  } else {
    return HomeRemoteDataSourceImpl(dio: dio);
  }
}
