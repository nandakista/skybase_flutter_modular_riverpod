import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/riverpod.dart';

part 'onboarding_notifier.g.dart';

@Riverpod(keepAlive: true)
class OnboardingNotifier extends _$OnboardingNotifier {
  final _tag = '[OnboardingNotifier]';

  @override
  bool build() {
    try {
      final storage = ref.read(appStorageServiceProvider);
      final bool isOnboardingCompleted = !storage.isFirstInstall();
      return isOnboardingCompleted;
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to get onboarding complete', e, stackTrace);
      return false;
    }
  }

  Future<void> complete() async {
    try {
      final storage = ref.read(appStorageServiceProvider);
      await storage.saveFirstInstall(false);
      state = true;
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to set onboarding complete', e, stackTrace);
    }
  }

  Future<void> reset() async {
    try {
      final storage = ref.read(appStorageServiceProvider);
      await storage.saveFirstInstall(true);
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to set onboarding complete', e, stackTrace);
    }
  }
}

@Riverpod(keepAlive: true)
bool shouldShowOnboarding(Ref ref) {
  final onboardingCompleted = ref.watch(onboardingProvider);
  return !onboardingCompleted;
}
