import 'package:third_parties/data.dart';

class AuthEntity extends Equatable {
  final String username;
  final String userId;
  final String sendType;

  const AuthEntity({
    required this.username,
    required this.userId,
    required this.sendType,
  });

  @override
  List<Object?> get props => [username, userId];
}
