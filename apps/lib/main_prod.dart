import 'package:commons/commons.dart';
import 'package:app/main.dart';

/// Main entry point for production flavor.
Future<void> main() async {
  await mainCommon(AppConfig.prod);
}
