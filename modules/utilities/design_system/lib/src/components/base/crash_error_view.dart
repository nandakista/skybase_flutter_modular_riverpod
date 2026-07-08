import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/riverpod.dart';

class CrashErrorView extends ConsumerWidget {
  final FlutterErrorDetails errorDetails;

  const CrashErrorView({
    super.key,
    required this.errorDetails,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    return Container(
      color: context.theme.colorScheme.surface,
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PrimaryImage(
            src: Assets.images.baseError.path,
            height: 144,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          Text(
            kDebugMode
                ? errorDetails.summary.toString()
                : locale.translations.errorState.errorTitle,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge?.copyWith(
              color: kDebugMode
                  ? context.theme.colorScheme.error
                  : context.theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            kDebugMode
                ? errorDetails.exceptionAsString()
                : locale.translations.errorState.crashErrorMessage,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
