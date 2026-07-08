import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/riverpod.dart';

enum DialogType { success, error, warning, retry, force }

class DialogAlert extends ConsumerWidget {
  final DialogType type;
  final String? title;
  final String? description;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Widget? header;
  final Color? backgroundColorHeader;
  final Color? confirmColor;
  final Color? cancelColor;
  final bool isDismissible;

  const DialogAlert({
    super.key,
    required this.type,
    required this.title,
    required this.description,
    required this.header,
    required this.onConfirm,
    required this.backgroundColorHeader,
    required this.isDismissible,
    this.onCancel,
    this.confirmText,
    this.cancelText,
    this.confirmColor,
    this.cancelColor,
  });

  factory DialogAlert.success({
    String? title,
    String? description,
    Widget? header,
    Color? backgroundColorHeader,
    required VoidCallback onConfirm,
    required bool isDismissible,
  }) => DialogAlert(
    type: DialogType.success,
    title: title,
    description: description,
    isDismissible: isDismissible,
    header: Padding(
      padding: const EdgeInsets.all(6.0),
      child:
          header ??
          PrimaryImage(
            src: Assets.icons.general.icSuccess.path,
            fit: BoxFit.contain,
          ),
    ),
    onConfirm: onConfirm,
    backgroundColorHeader: backgroundColorHeader,
    confirmColor: Colors.green,
  );

  factory DialogAlert.error({
    String? title,
    String? description,
    Widget? header,
    Color? backgroundColorHeader,
    required VoidCallback onConfirm,
    required bool isDismissible,
  }) => DialogAlert(
    type: DialogType.error,
    title: title,
    description: description,
    isDismissible: isDismissible,
    header: Padding(
      padding: const EdgeInsets.all(6.0),
      child:
          header ??
          PrimaryImage(
            src: Assets.icons.general.icFailed.path,
            fit: BoxFit.contain,
          ),
    ),
    onConfirm: onConfirm,
    backgroundColorHeader: backgroundColorHeader,
    confirmColor: Colors.red[700],
  );

  factory DialogAlert.warning({
    String? title,
    String? description,
    String? confirmText,
    String? cancelText,
    Widget? header,
    Color? backgroundColorHeader,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
    required bool isDismissible,
  }) => DialogAlert(
    type: DialogType.warning,
    title: title,
    description: description,
    isDismissible: isDismissible,
    header:
        header ??
        PrimaryImage(
          src: Assets.icons.general.icWarning.path,
          color: Colors.orange,
          fit: BoxFit.contain,
        ),
    onConfirm: onConfirm,
    onCancel: onCancel,
    confirmText: confirmText ?? 'Ya',
    cancelText: cancelText,
    backgroundColorHeader: backgroundColorHeader,
  );

  factory DialogAlert.retry({
    String? title,
    String? description,
    String? confirmText,
    String? cancelText,
    Widget? header,
    Color? backgroundColorHeader,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
    required bool isDismissible,
  }) => DialogAlert(
    type: DialogType.retry,
    title: title,
    description: description,
    confirmText: confirmText,
    cancelText: cancelText,
    isDismissible: isDismissible,
    header: Padding(
      padding: const EdgeInsets.all(6),
      child:
          header ??
          PrimaryImage(
            src: Assets.icons.general.icFailed.path,
            fit: BoxFit.contain,
          ),
    ),
    onConfirm: onConfirm,
    onCancel: onCancel,
    backgroundColorHeader: backgroundColorHeader,
  );

  factory DialogAlert.force({
    String? title,
    String? confirmText,
    required String description,
    Widget? header,
    Color? backgroundColorHeader,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
    required bool isDismissible,
  }) => DialogAlert(
    type: DialogType.force,
    title: title,
    description: description,
    isDismissible: isDismissible,
    header:
        header ??
        PrimaryImage(
          src: Assets.icons.general.icWarning.path,
          color: Colors.orange,
          fit: BoxFit.contain,
        ),
    onConfirm: onConfirm,
    confirmText: confirmText,
    backgroundColorHeader: backgroundColorHeader,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    String defaultTitle = switch (type) {
      DialogType.success => locale.translations.dialog.success,
      DialogType.error => locale.translations.dialog.failed,
      DialogType.warning => locale.translations.dialog.warning,
      DialogType.retry => locale.translations.dialog.failed,
      DialogType.force => locale.translations.dialog.warning,
    };

    String defaultConfirmText = switch (type) {
      DialogType.success => locale.translations.dialog.yes,
      DialogType.error => locale.translations.dialog.yes,
      DialogType.warning => locale.translations.dialog.yes,
      DialogType.retry => locale.translations.dialog.tryAgain,
      DialogType.force => locale.translations.dialog.ok,
    };

    return PopScope(
      canPop: isDismissible,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            Wrap(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 32,
                  ),
                  margin: const EdgeInsets.only(top: 26),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(17),
                    boxShadow: [
                      BoxShadow(
                        color: context.isDarkMode
                            ? AppColors.primary
                            : Colors.black,
                        offset: const Offset(0.0, 0.0),
                        blurRadius: 10.0,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 64),
                      Text(
                        title ?? defaultTitle,
                        style: context.appTypography.h4Semibold.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.black87
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description ?? defaultTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      SkyButton.primary(
                        text: confirmText ?? defaultConfirmText,
                        backgroundColor: confirmColor ?? AppColors.primary,
                        onPressed: () {
                          onConfirm?.call();
                        },
                      ),
                      const SizedBox(height: 8),
                      Visibility(
                        visible: (onCancel != null),
                        child: SkyButton.secondary(
                          text: cancelText ?? locale.translations.dialog.no,
                          color: cancelColor ?? AppColors.primary,
                          onPressed: () {
                            onCancel?.call();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              left: 16,
              right: 16,
              child: CircleAvatar(
                backgroundColor:
                    backgroundColorHeader ??
                    Theme.of(context).scaffoldBackgroundColor,
                radius: 50,
                child: header,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
