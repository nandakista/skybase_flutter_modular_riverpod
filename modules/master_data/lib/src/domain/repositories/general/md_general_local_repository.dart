import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

abstract interface class MdGeneralRepository {
  Future<Either<Failure, bool>> clearMasterData();
}
