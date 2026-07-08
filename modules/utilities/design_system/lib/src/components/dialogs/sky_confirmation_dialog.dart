import 'package:resources/resources.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// A reusable confirmation dialog component following Skybase design system.
///
/// Displays a modal dialog with:
/// - Title
/// - Message
/// - Close button (X) in top right
/// - Cancel button (outlined)
/// - Confirmation button (filled)
///
/// Example:
/// ```dart
/// final confirmed = await SkyConfirmationDialog.show(
///   context: context,
///   title: 'Hapus Sampel?',
///   message: 'Hapus SPC-001? Tindakan ini tidak dapat dibatalkan.',
///   confirmText: 'Ya, Hapus',
///   isDanger: true,
/// );
/// if (confirmed == true) {
///   // Perform delete action
/// }
/// ```
class SkyConfirmationDialog extends StatelessWidget {
  /// Creates a new instance of [SkyConfirmationDialog].
  const SkyConfirmationDialog({
    required this.title,
    required this.message,
    this.cancelText = 'Batal',
    this.confirmText = 'Ya, Lanjutkan',
    this.isDanger = false,
    this.content,
    this.buttonTextStyle,
    this.buttonSize,
    this.insetPadding,
    super.key,
  });

  /// Optional widget content to replace message
  final Widget? content;

  /// Dialog title
  final String title;

  /// Dialog message/description
  final String message;

  /// Cancel button text
  final String cancelText;

  /// Confirm button text
  final String confirmText;

  /// Whether this is a dangerous action (uses red color for confirm button)
  final bool isDanger;

  final TextStyle? buttonTextStyle;

  final SkyButtonSize? buttonSize;

  final EdgeInsets? insetPadding;

  /// Shows the confirmation dialog and returns true if confirmed, false if cancelled
  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,
    String cancelText = 'Batal',
    String confirmText = 'Ya, Lanjutkan',
    bool isDanger = false,
    Widget? content,
    TextStyle? buttonTextStyle,
    SkyButtonSize? buttonSize,
    EdgeInsets? insetPadding,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => SkyConfirmationDialog(
        insetPadding: insetPadding,
        title: title,
        message: message,
        content: content,
        cancelText: cancelText,
        confirmText: confirmText,
        isDanger: isDanger,
        buttonTextStyle: buttonTextStyle,
        buttonSize: buttonSize,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: insetPadding ?? const EdgeInsets.symmetric(horizontal: 35),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        clipBehavior: Clip.none, // Important: allows content to overflow
        children: [
          // ===== Main dialog content =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with title
                Text(
                  title,
                  style: context.appTypography.bodyLargeBold.withColor(
                    context.appColors.gray100,
                  ),
                ),
                const SizedBox(height: 4),
                // Message or Content
                if (content != null)
                  content!
                else
                  Text(
                    message,
                    style: context.appTypography.labelLargeRegular.withColor(
                      context.appColors.neutral60,
                    ),
                  ),
                const SizedBox(height: 20),
                // Action buttons
                Row(
                  children: [
                    // Cancel button
                    Expanded(
                      child: SkyButton.secondary(
                        onPressed: () => Navigator.pop(context, false),
                        text: cancelText,
                        borderColor: context.appColors.neutral10,
                        size: buttonSize ?? SkyButtonSize.default_,
                        textStyle:
                            buttonTextStyle ??
                            context.appTypography.bodyMediumSemibold.withColor(
                              context.appColors.gray100,
                            ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Confirm button
                    Expanded(
                      child: SkyButton.primary(
                        onPressed: () => Navigator.pop(context, true),
                        text: confirmText,
                        size: buttonSize ?? SkyButtonSize.default_,
                        textStyle:
                            buttonTextStyle ??
                            context.appTypography.bodyMediumSemibold.withColor(
                              context.appColors.white,
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ===== Close button positioned outside the dialog =====
          Positioned(
            top: -4,
            right: -4, // Negative value to position outside the dialog
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context, false),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Assets.icons.general.closeIcon.svg(
                    width: 16,
                    height: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
