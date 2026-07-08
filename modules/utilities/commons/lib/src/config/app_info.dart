import 'dart:io';

import 'package:third_parties/third_parties.dart';

class AppInfo {
  static late PackageInfo _packageInfo;

  /// Device + Signing Key
  static String? _androidId;

  /// Device + TeamID Developer
  static String? _iOSId;

  static Future<void> init() async {
    _packageInfo = await PackageInfo.fromPlatform();
  }

  static String get appVersion => _packageInfo.version;
  static String get buildNumber => _packageInfo.buildNumber;
  static String get packageName => _packageInfo.packageName;
  static String? get androidId => _androidId;
  static String? get iOSId => _iOSId;
  static String get deviceId =>
      Platform.isIOS ? iOSId.toString() : androidId.toString();
}
