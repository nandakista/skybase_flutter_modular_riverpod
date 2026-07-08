import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Custom OTP Input field with 6 digits.
///
/// Uses a hidden TextField for input handling and renders 6 individual boxes.
class SkyOtpInput extends StatefulWidget {
  const SkyOtpInput({
    required this.controller,
    this.autoFocus = false,
    this.errorText,
    this.onChanged,
    this.onCompleted,
    super.key,
  });

  /// Controller for the text field
  final TextEditingController controller;

  final bool autoFocus;

  /// Error text to display below the input
  final String? errorText;

  /// Callback when value changes
  final ValueChanged<String>? onChanged;

  /// Callback when all 6 digits are entered
  final ValueChanged<String>? onCompleted;

  @override
  State<SkyOtpInput> createState() => _SkyOtpInputState();
}

class _SkyOtpInputState extends State<SkyOtpInput> {
  late final FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    if (widget.autoFocus) {
      _focusNode.requestFocus();
    }
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque, // Ensure tap works on empty space
          onTap: () {
            _focusNode.requestFocus();
            // Explicitly show keyboard even if focus node already has focus
            SystemChannels.textInput.invokeMethod('TextInput.show');
          },
          child: Stack(
            children: [
              // Hidden TextField for input handling (invisible but non-zero size for focus)
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: false,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    onChanged: (value) {
                      widget.onChanged?.call(value);
                      if (value.length == 6) {
                        widget.onCompleted?.call(value);
                      }
                      setState(() {}); // Rebuild to update boxes
                    },
                    // Hide cursor and text
                    showCursor: false,
                    enableInteractiveSelection: false,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: '',
                    ),
                  ),
                ),
              ),

              // Visual Boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  final text = widget.controller.text;
                  final char = index < text.length ? text[index] : '';
                  final isCurrent = index == text.length;
                  final isFilled = index < text.length;

                  // Box Border Color Logic
                  Color borderColor = colors.gray20;
                  if (hasError) {
                    borderColor = colors.secondary; // #FA6619
                  } else if (_isFocused && isCurrent) {
                    borderColor = colors.secondary; // #FA6619
                  } else if (isFilled) {
                    borderColor = colors.gray20; // Grey for filled boxes
                  }

                  // Box Background Logic could be added here if needed

                  return Container(
                    width:
                        50, // Making it a square box (approx based on row width)
                    height: 50, // Square as requested
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: borderColor,
                        width: (_isFocused && isCurrent) || hasError ? 2.0 : 1,
                      ),
                    ),
                    child: Text(
                      char,
                      style: typography.h2Semibold.copyWith(
                        color: hasError
                            ? colors
                                  .secondary // #FA6619
                            : colors.textColor90,
                        fontSize:
                            24, // Explicit size override based on visual check
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),

        // Error Text
        if (hasError) ...[
          const SizedBox(height: 8),
          Text(
            widget.errorText!,
            style: typography.labelLargeRegular.copyWith(
              color: colors.secondary, // #FA6619
              height: 16 / 12,
            ),
          ),
        ],
      ],
    );
  }
}
