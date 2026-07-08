import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:offline_module/offline_module.dart';
import 'package:offline_module/src/pages/offline_data/temperature/offline_temperature_section.dart';
import 'package:offline_module/src/pages/offline_data/feed/offline_feed_section.dart';
import 'package:third_parties/riverpod.dart';

class OfflineDataPage extends HookConsumerWidget {
  const OfflineDataPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(offlineModuleResolverProvider);
    final tabBarController = useTabController(initialLength: 2);

    return SkyScaffold(
      appBar: SkyAppBar(
        title: locale.translations.screenTitle,
        height: 100,
        horizontalPadding: 12,
        bottom: TabBar(
          controller: tabBarController,
          tabs: const [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Text("Empty View"),
                ],
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Text("Error View"),
                ],
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabBarController,
        children: const [OfflineFeedSection(), OfflineTemperatureSection()],
      ),
    );
  }
}
