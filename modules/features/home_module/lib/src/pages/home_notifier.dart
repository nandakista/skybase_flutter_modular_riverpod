import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/riverpod.dart';

part 'home_notifier.g.dart';

@riverpod
class BrandTypesNotifier extends _$BrandTypesNotifier
    with PaginationNotifierMixin<BrandTypeEntity> {
  String? _query;

  @override
  PaginationState<BrandTypeEntity> build() {
    return const PaginationState();
  }

  void setFilter(String? value) {
    _query = value;
  }

  @override
  Future<List<BrandTypeEntity>> fetchData({
    required int page,
    required int perPage,
  }) async {
    final usecase = ref.read(getBrandTypesUsecaseProvider);

    final result = await usecase(page: page, perPage: perPage, query: _query);

    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => data,
    );
  }
}
