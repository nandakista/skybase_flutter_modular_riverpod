import 'package:data/data.dart';

enum AppConnection { offline, online }

extension AppConnectionExtension on AppConnection {
  DataSource toDataSource() => switch (this) {
    AppConnection.offline => DataSource.local,
    AppConnection.online => DataSource.network,
  };
}
