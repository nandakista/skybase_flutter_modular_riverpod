import 'app_flavors.dart';

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
    required this.enableCrashReporting,
    this.showSchedulerMonitor = true,
    this.showTalkerDebugButton = false,
    this.showDbViewerButton = false,
    this.showFlavorBanner = true,
    this.showMaterialDebugBanner = true,
    this.useMockApi = false,
    this.mockApiDelayMs = 0,
  });

  final AppFlavor flavor;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;
  final bool enableCrashReporting;
  final bool showSchedulerMonitor;
  final bool showTalkerDebugButton;
  final bool showDbViewerButton;
  final bool showFlavorBanner;
  final bool showMaterialDebugBanner;
  final bool useMockApi;
  final int mockApiDelayMs;

  static const AppConfig dev = AppConfig(
    flavor: AppFlavor.dev,
    appName: 'Skybase Modular Dev',
    apiBaseUrl: 'https://dancare-admin.web.id',
    enableLogging: true,
    enableCrashReporting: false,
    showTalkerDebugButton: false,
    showDbViewerButton: true,
  );

  static const AppConfig staging = AppConfig(
    flavor: AppFlavor.staging,
    appName: 'Skybase Modular Staging',
    apiBaseUrl: 'https://dancare-admin.web.id',
    enableLogging: true,
    enableCrashReporting: true,
    showFlavorBanner: false,
    showMaterialDebugBanner: false,
    showDbViewerButton: true,
  );

  static const AppConfig prod = AppConfig(
    flavor: AppFlavor.prod,
    appName: 'Skybase Modular',
    apiBaseUrl: 'https://dancare-admin.web.id',
    enableLogging: true,
    enableCrashReporting: true,
    showFlavorBanner: false,
    showMaterialDebugBanner: false,
    showDbViewerButton: false,
  );

  static AppConfig fromFlavor(AppFlavor flavor) {
    return switch (flavor) {
      AppFlavor.dev => dev,
      AppFlavor.staging => staging,
      AppFlavor.prod => prod,
    };
  }
}
