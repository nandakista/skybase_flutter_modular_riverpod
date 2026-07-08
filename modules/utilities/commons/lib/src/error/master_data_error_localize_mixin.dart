import 'package:commons/commons.dart';

mixin MasterDataErrorLocalizeMixin {
  String localizeFailureCode(
    Failure failure, {
    required String unsyncMessage,
    required String operationErrorMessage,
  }) {
    return switch (failure.code) {
      'DB_MASTER_DATA_UNSYNC' => unsyncMessage,
      'DB_OPERATION_ERROR' => operationErrorMessage,
      _ => failure.message,
    };
  }
}
