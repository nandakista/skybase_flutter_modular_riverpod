enum AppFlavor { dev, staging, prod }

const _flavorName = String.fromEnvironment('APP_FLAVOR', defaultValue: 'dev');

final AppFlavor currentFlavor = AppFlavor.values.firstWhere(
  (f) => f.name == _flavorName,
  orElse: () => AppFlavor.dev,
);

extension AppFlavorExtensions on AppFlavor {
  bool get isDevelopment => this == AppFlavor.dev;

  bool get isStaging => this == AppFlavor.staging;

  bool get isProduction => this == AppFlavor.prod;
}
