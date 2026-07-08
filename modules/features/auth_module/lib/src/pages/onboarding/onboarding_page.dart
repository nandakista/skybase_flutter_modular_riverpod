import 'package:resources/gen/assets.gen.dart';
import 'package:auth_module/src/locale/auth_module_resolver.dart';
import 'package:auth_module/src/pages/onboarding/onboarding_notifier.dart';
import 'package:auth_module/src/pages/onboarding/widgets/onboarding_action_buttons.dart';
import 'package:auth_module/src/pages/onboarding/widgets/onboarding_page_indicator.dart';
import 'package:auth_module/src/pages/onboarding/widgets/onboarding_slide.dart';
import 'package:auth_module/src/router/auth_route_paths.dart';
import 'package:flutter/material.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';
import 'package:third_parties/ui.dart';

class OnboardingPage extends HookConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(authModuleResolverProvider);
    final translations = locale.translations;
    final pageController = usePageController();
    final currentPage = useState(0);

    final slides = [
      OnboardingSlideData(
        image: Assets.images.onboarding1,
        title: translations.onboarding.title1,
        description: translations.onboarding.description1,
      ),
      OnboardingSlideData(
        image: Assets.images.onboarding2,
        title: translations.onboarding.title2,
        description: translations.onboarding.description2,
      ),
      OnboardingSlideData(
        image: Assets.images.onboarding3,
        title: translations.onboarding.title3,
        description: translations.onboarding.description3,
      ),
    ];

    final isLastPage = currentPage.value == slides.length - 1;

    void goToNextPage() {
      AppLogger.debug(
        '[OnboardingScreen] goToNextPage called - currentPage: ${currentPage.value}, isLastPage: $isLastPage',
      );

      if (isLastPage) {
        AppLogger.debug(
          '[OnboardingScreen] Completing onboarding from goToNextPage',
        );
        _completeOnboarding(context, ref);
      } else {
        AppLogger.debug('[OnboardingScreen] Moving to next page');
        pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }

    void skipOnboarding() {
      AppLogger.debug(
        '[OnboardingScreen] skipOnboarding called - completing onboarding',
      );
      _completeOnboarding(context, ref);
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        FlutterNativeSplash.remove();
      });
      return null;
    }, []);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Logo at top
            Padding(
              padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Assets.icons.general.logo.svg(height: 32),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: slides.length,
                onPageChanged: (index) {
                  AppLogger.debug('[OnboardingScreen] Page changed to: $index');
                  currentPage.value = index;
                },
                itemBuilder: (context, index) {
                  return OnboardingSlide(data: slides[index]);
                },
              ),
            ),

            // Page Indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OnboardingPageIndicator(
                currentPage: currentPage.value,
                totalPages: slides.length,
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OnboardingActionButtons(
                translations: translations,
                isLastPage: isLastPage,
                onNext: goToNextPage,
                onSkip: skipOnboarding,
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _completeOnboarding(BuildContext context, WidgetRef ref) {
    AppLogger.debug(
      '[OnboardingScreen] _completeOnboarding called - marking as completed and navigating to welcome',
    );

    // Mark onboarding as completed
    ref.read(onboardingProvider.notifier).complete();
    AppLogger.debug('[OnboardingScreen] Onboarding marked as completed');

    // Navigate to welcome screen
    context.go(AuthRoutePaths.login);
    AppLogger.debug('[OnboardingScreen] Navigation to welcome initiated');
  }
}
