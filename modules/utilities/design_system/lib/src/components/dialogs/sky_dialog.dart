import 'package:resources/resources.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// A reusable informational dialog component following Skybase design system.
///
/// Displays a modal dialog with:
/// - Optional icon (warning, info, error, success)
/// - Title
/// - Message
/// - Single action button (OK)
/// - Optional close button (X) - can be disabled for critical dialogs
/// - Optional tap-outside-to-dismiss - can be disabled for critical dialogs
///
/// This dialog is ideal for:
/// - Session expiration notifications
/// - Important system messages
/// - Alerts that require user acknowledgment
///
/// Example (Critical - Non-dismissible):
/// ```dart
/// await SkyInfoDialog.show(
///   context: context,
///   title: 'Session Expired',
///   message: 'Your session has expired. Please log in again.',
///   buttonText: 'OK',
///   isDismissible: false,
///   showCloseButton: false,
///   icon: Icon(Icons.warning_amber_rounded, size: 48, color: Colors.orange),
/// );
/// ```
///
/// Example (Standard - Dismissible):
/// ```dart
/// await SkyInfoDialog.show(
///   context: context,
///   title: 'Success',
///   message: 'Your changes have been saved.',
///   buttonText: 'Got it',
///   icon: Icon(Icons.check_circle, size: 48, color: Colors.green),
/// );
/// ```
class SkyDialog extends StatelessWidget {
  /// Creates a new instance of [SkyInfoDialog].
  const SkyDialog({
    required this.title,
    this.message,
    this.icon,
    this.isDismissible = true,
    this.showCloseButton = true,
    this.content,
    this.crossAxisAlignment,
    super.key,
  });

  /// Optional widget content to replace message
  final Widget? content;

  /// Dialog title
  final String title;

  /// Dialog message/description
  final String? message;

  /// Optional icon to display above title
  final Widget? icon;

  /// Whether the dialog can be dismissed by tapping outside or back button
  ///
  /// Set to false for critical dialogs that require user acknowledgment
  final bool isDismissible;

  /// Whether to show the close (X) button in top right
  ///
  /// Set to false for critical dialogs to force button press
  final bool showCloseButton;

  final CrossAxisAlignment? crossAxisAlignment;

  /// Shows the info dialog and waits for dismissal
  ///
  /// Returns when the dialog is dismissed (button pressed or backdrop tapped)
  static Future<void> show({
    required BuildContext context,
    required String title,
    required String message,
    String buttonText = 'OK',
    Widget? icon,
    bool isDismissible = true,
    bool showCloseButton = true,
    Widget? content,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: isDismissible,
      builder: (context) => PopScope(
        // Prevent back button dismissal if not dismissible
        canPop: isDismissible,
        child: SkyInfoDialog(
          title: title,
          message: message,
          content: content,
          buttonText: buttonText,
          icon: icon,
          isDismissible: isDismissible,
          showCloseButton: showCloseButton,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        clipBehavior: Clip.none, // Important: allows close button to overflow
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
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: [
                // Optional icon
                if (icon != null) ...[
                  Center(child: icon!),
                  const SizedBox(height: 16),
                ],

                // Title
                Text(
                  title,
                  style: context.appTypography.bodyLargeBold.withColor(
                    context.appColors.gray100,
                  ),
                ),
                const SizedBox(height: 4),

                if (message != null) ...[
                  Text(
                    message.toString(),
                    style: context.appTypography.labelLargeRegular.withColor(
                      context.appColors.neutral60,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],

                if (content != null) ...[
                  const SizedBox(height: 12),
                  content!,
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),

          // ===== Close button (conditional) =====
          if (showCloseButton)
            Positioned(
              top: -4,
              right: -4, // Negative value to position outside the dialog
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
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
