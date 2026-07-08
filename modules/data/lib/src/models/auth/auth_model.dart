import 'package:domain/domain.dart';

class AuthModel {
  final String? username;
  final String? userId;
  final String? sendType;

  const AuthModel({this.username, this.userId, this.sendType});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      username: json['username'],
      userId: json['userid'],
      sendType: json['sendType'],
    );
  }

  Map<String, dynamic> toJson() => {
    'username': username,
    'userid': userId,
    'sendType': sendType,
  };
}

extension AuthModelExtension on AuthModel {
  AuthEntity toEntity() => AuthEntity(
    username: username ?? '',
    userId: userId ?? '',
    sendType: sendType ?? '',
  );
}
