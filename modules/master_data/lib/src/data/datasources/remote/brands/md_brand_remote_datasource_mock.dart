import 'package:commons/commons.dart';
import 'package:master_data/src/data/models/brand_type/md_brand_model.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/data.dart';

import 'md_brand_remote_datasource.dart';

class MdBrandRemoteDatasourceMock implements MdUnitRemoteDatasource {
  final String _tag = '[MdUnitRemoteDatasourceMock]';

  @override
  Future<Either<Failure, List<MdBrandModel>>> getBrands() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final mockData = await MockHelper.loadJsonFile(
        path: Assets.jsons.mockData.masterData.mdBrands,
      );

      final result = mockData['data'];
      if (result == null) {
        return const Right([]);
      }
      final units = (result as List)
          .map((json) => MdBrandModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return Right(units);
    } catch (e) {
      return Left(NetworkFailure.serverError('$_tag Unexpected error: $e'));
    }
  }
}
