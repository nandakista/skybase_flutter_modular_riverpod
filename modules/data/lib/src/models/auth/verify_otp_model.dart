import 'package:domain/domain.dart';

class VerifyOtpModel {
  final String? token;

  const VerifyOtpModel({this.token});

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpModel(
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() => {
    'token': token,
  };
}

extension VerifyOtpModelExtension on VerifyOtpModel {
  VerifyOtpEntity toEntity() => VerifyOtpEntity(
    token: token.toString()
  );
}
