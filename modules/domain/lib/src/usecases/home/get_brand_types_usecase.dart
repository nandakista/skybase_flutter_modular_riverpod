import 'package:commons/commons.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/third_parties.dart';

part 'get_brand_types_usecase.g.dart';

class GetBrandTypesUsecase {
  final HomeRepository _repository;

  GetBrandTypesUsecase({required HomeRepository repository})
      : _repository = repository;

  Future<Either<Failure, List<BrandTypeEntity>>> call({
    required int page,
    required int perPage,
    String? query,
  }) {
    return _repository.getBrandTypes(
      page: page,
      perPage: perPage,
      query: query,
    );
  }
}

@Riverpod(keepAlive: true)
GetBrandTypesUsecase getBrandTypesUsecase(Ref ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return GetBrandTypesUsecase(repository: repository);
}
