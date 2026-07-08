import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

// import 'package:offline_module/src/locale/offline_module_resolver.dart';
import 'package:third_parties/riverpod.dart';

enum OffmTempActionType { delete, submit }

class OfflineTemperatureSection extends HookConsumerWidget {
  const OfflineTemperatureSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final locale = ref.watch(offlineModuleResolverProvider);

    return SkyScaffold(
      body: ErrorView(
        onRetry: () {
          SnackBarHelper.error(context: context, message: 'Retrying Error');
        },
      ),
    );
  }
}
