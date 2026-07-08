import 'package:app/core/auth/auth_service.dart';
import 'package:third_parties/third_parties.dart';

part 'user_id_notifier.g.dart';

@riverpod
Future<String?> userId(Ref ref) async {
  final authService = ref.read(authServiceProvider);
  final result = await authService.getUserId();
  return result;
}