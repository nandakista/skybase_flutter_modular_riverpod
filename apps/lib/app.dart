import 'package:app/l10n/strings.g.dart';
import 'package:app/widgets/auth_event_listener.dart';
import 'package:app/widgets/db_viewer_button.dart';
import 'package:app/widgets/talker_button.dart';
import 'package:app_routes/app_routes.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';
import 'core/auth/auth_service.dart';
import 'core/global_providers/locale/global_locale_provider.dart';

class App extends HookConsumerWidget {
  const App({required this.config, super.key});

  final AppConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStateAsync = ref.watch(authStateProvider);

    useEffect(() {
      ref.read(globalLocaleProvider);
      ref.read(designSystemModuleResolverProvider);
      return null;
    }, []);

    final routerRef = useRef<GoRouter?>(null);
    if (routerRef.value == null) {
      routerRef.value = AppRouter.createRouter(ref, authStateAsync);
      AppRouter.currentRouter = routerRef.value;
    }

    final router = routerRef.value!;

    return TranslationProvider(
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            title: config.appName,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.lightTheme,
            themeMode: ThemeMode.light,
            debugShowCheckedModeBanner: config.showMaterialDebugBanner,
            locale: TranslationProvider.of(context).flutterLocale,
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: router,
            builder: (context, widget) {
              ErrorWidget.builder = (FlutterErrorDetails error) {
                return CrashErrorView(errorDetails: error);
              };

              final appContent = Stack(
                children: [
                  AuthEventListener(child: widget ?? const SizedBox.shrink()),
                  TalkerDebugButton(config: config),
                  DbViewerButton(config: config),
                ],
              );

              if (kDebugMode && config.showFlavorBanner) {
                return Banner(
                  location: BannerLocation.topStart,
                  message: config.flavor.name.toUpperCase(),
                  color: Colors.green.withAlpha(150),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                  textDirection: TextDirection.ltr,
                  child: appContent,
                );
              }
              return appContent;
            },
          );
        },
      ),
    );
  }
}
