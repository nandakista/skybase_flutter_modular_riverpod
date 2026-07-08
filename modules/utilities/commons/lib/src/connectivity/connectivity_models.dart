import 'package:third_parties/data.dart';

enum ConnectivityStatus { connected, disconnected, unknown }

@immutable
class AppConnectivityResult extends Equatable {
  const AppConnectivityResult({required this.status, this.type, this.message});

  final ConnectivityStatus status;
  /// Connection type (wifi, mobile, etc.)
  final String? type;
  final String? message;

  bool get isConnected => status == ConnectivityStatus.connected;
  bool get isDisconnected => status == ConnectivityStatus.disconnected;

  @override
  String toString() => 'AppConnectivityResult(status: $status, type: $type)';

  @override
  List<Object?> get props => [status, type, message];
}
