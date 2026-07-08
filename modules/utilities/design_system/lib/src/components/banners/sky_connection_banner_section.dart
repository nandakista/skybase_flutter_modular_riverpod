import 'package:design_system/src/components/banners/sky_connection_status_banner.dart';
import 'package:design_system/src/locale/design_system_module_resolver.dart';
import 'package:app/core/global_providers/connectivity/connectivity_provider.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/riverpod.dart';

/// Connection status banner section.
///
/// This widget manages the connection status banner display and animations.
/// It automatically shows/hides based on connectivity changes and can be
/// manually dismissed by users.
///
/// Usage in Scaffold body:
/// ```dart
/// Column(
///   children: [
///     const SkyConnectionBannerSection(),
///     Expanded(child: mainContent),
///   ],
/// )
/// ```
///
/// Usage in SkyScaffold (automatic):
/// ```dart
/// SkyScaffold(
///   body: MyContent(), // Banner included automatically
/// )
/// ```
class SkyConnectionBannerSection extends ConsumerWidget {
  const SkyConnectionBannerSection({
    super.key,
    this.connectedMessage,
    this.disconnectedMessage,
  });

  final String? connectedMessage;
  final String? disconnectedMessage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch banner state from provider
    final bannerStateAsync = ref.watch(connectivityBannerStateProvider);
    // Watch locale from resolver
    final locale = ref.watch(designSystemModuleResolverProvider);

    return bannerStateAsync.when(
      data: (SkyConnectionBannerState bannerState) {
        // Only show banner if it's not hidden
        if (bannerState == SkyConnectionBannerState.hidden) {
          return const SizedBox.shrink();
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position:
                    Tween<Offset>(
                      begin: const Offset(0, -1),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                      ),
                    ),
                child: child,
              ),
            );
          },
          child: SkyConnectionStatusBanner(
            key: ValueKey(bannerState),
            state: bannerState,
            locale: locale,
            message: bannerState == SkyConnectionBannerState.connected
                ? connectedMessage
                : bannerState == SkyConnectionBannerState.disconnected
                ? disconnectedMessage
                : null,
            onClose: () {
              ref.read(connectivityBannerNotifierProvider).hideBanner();
            },
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (Object error, StackTrace stackTrace) => const SizedBox.shrink(),
    );
  }
}
