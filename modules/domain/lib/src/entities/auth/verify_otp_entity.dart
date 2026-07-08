import 'package:third_parties/data.dart';

class VerifyOtpEntity extends Equatable {
  final String token;

  const VerifyOtpEntity({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
