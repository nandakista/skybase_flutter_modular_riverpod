/* Created by
   nanda.kista@gmail.com
*/

import 'dart:developer';
import 'dart:ui';

import 'package:third_parties/version_updater.dart';

class InAppUpdateHelper {
  String tag = 'InAppUpdateHelper::->';

  static InAppUpdateHelper? _instance;

  static InAppUpdateHelper get instance {
    _instance ??= InAppUpdateHelper();
    return _instance!;
  }

  Future<void> checkForUpdate({
    required bool infoUpdate,
    required bool forceUpdate,
    required VoidCallback onFallbackUpdate,
    required VoidCallback onFailedUpdate,
  }) async {
    if (!infoUpdate && !forceUpdate) return;
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability == UpdateAvailability.updateAvailable) {
        if (forceUpdate && info.immediateUpdateAllowed) {
          await InAppUpdate.performImmediateUpdate();
        } else if (infoUpdate && info.flexibleUpdateAllowed) {
          await InAppUpdate.startFlexibleUpdate().then((result) {
            if (result == AppUpdateResult.success) {
              InAppUpdate.completeFlexibleUpdate();
            } else if (result == AppUpdateResult.inAppUpdateFailed) {
              onFailedUpdate();
            }
          });
        } else {
          log('$tag cannot handle');
          /// Handle update by remote config when InAppUpdate can not handled it
          onFallbackUpdate();
        }
      } else {
        log('$tag update not detected');
        /// Sometimes update available but not trigger inAppUpdate
        /// so called remote config to show update info to User
        onFallbackUpdate();
      }
    } catch (e, stack) {
      log("$tag error: $e, $stack");

      /// Some case throw exception and not showing inAppUpdate popup (like a low storage, battery, etc)
      /// So to make the user aware that is an update version,
      /// so called remote config to show update info to User
      onFallbackUpdate();
    }
  }
}
