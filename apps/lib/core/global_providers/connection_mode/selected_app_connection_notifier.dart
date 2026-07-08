import 'package:data/data.dart';
import 'package:third_parties/third_parties.dart';

import 'app_connection.dart';

part 'selected_app_connection_notifier.g.dart';

@riverpod
class SelectedAppConnectionNotifier
    extends _$SelectedAppConnectionNotifier {
  @override
  AppConnection build() {
    final storage = ref.read(appStorageServiceProvider);
    final appType = storage.getAppConnection();
    return appType ?? AppConnection.online;
  }

  Future<AppConnection> change(AppConnection appConnection) async {
    AppConnection result = switch (appConnection) {
      AppConnection.online => AppConnection.offline,
      AppConnection.offline => AppConnection.online,
    };
    state = result;
    await ref.read(appStorageServiceProvider).saveAppConnection(result);
    return result;
  }
}
