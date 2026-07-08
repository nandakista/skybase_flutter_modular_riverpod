import 'package:master_data/master_data.dart';
import 'package:third_parties/riverpod.dart';

part 'brands_notifier.g.dart';

@riverpod
class BrandsNotifier extends _$BrandsNotifier {
  @override
  Future<List<MdBrandEntity>?> build() async {
    return getBrands(ref);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }

  Future<List<MdBrandEntity>> getBrands(Ref ref) async {
    final service = ref.read(masterDataServiceProvider);
    final result = await service.getBrands();
    return result.fold(
      (failure) => throw failure.message,
      (dataResult) => dataResult.data,
    );
  }
}
