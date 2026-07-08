import 'package:domain/domain.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

part 'login_usecase.g.dart';

class LoginUsecase {
  const LoginUsecase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, AuthEntity>> call({
    required String username,
    required String password,
  }) async {
    return _repository.login(
      username: username,
      password: password,
    );
  }
}

@Riverpod(keepAlive: true)
LoginUsecase loginUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUsecase(repository);
}
