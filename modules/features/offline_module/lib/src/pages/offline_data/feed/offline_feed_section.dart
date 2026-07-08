import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:offline_module/src/locale/offline_module_resolver.dart';
import 'package:third_parties/riverpod.dart';

enum OffmFeedActionType { delete, submit }

class OfflineFeedSection extends HookConsumerWidget {
  const OfflineFeedSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(offlineModuleResolverProvider);

    return SkyScaffold(
      body: EmptyView(
        emptyTitle: locale.translations.feed.emptyTitle,
        emptySubtitle: locale.translations.feed.emptySubtitle,
      ),
    );
  }
}
