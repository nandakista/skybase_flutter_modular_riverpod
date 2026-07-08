import 'package:app/app.dart';
import 'package:app/widgets/device_preview_wrapper.dart';
import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:commons/commons.dart';
import 'package:flutter/services.dart';
import 'package:third_parties/third_parties.dart';

/// Default main entry point (uses dev flavor as default).
Future<void> main() async {
  await mainCommon(AppConfig.dev);
}

Future<void> mainCommon(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();

  AppOrientation.lock([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);
  AppLogger.initialize(config);
  await initializeDateFormatting('id_ID');
  await AppInfo.init();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    DevicePreviewWrapper(
      enabled: false,
      child: ProviderScope(
        retry: (int retryCount, error) {
          int maxRetryCount = 0;
          if (retryCount >= maxRetryCount) return null;
          if (error is ProviderException) return null;
          return Duration(milliseconds: 200 * (1 << retryCount));
        },
        overrides: [
          appConfigProvider.overrideWithValue(config),
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: App(config: config),
      ),
    ),
  );
}
