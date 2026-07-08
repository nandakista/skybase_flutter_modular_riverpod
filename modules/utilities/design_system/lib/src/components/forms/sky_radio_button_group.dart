import 'package:design_system/src/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SkyRadioButtonGroup<T> extends StatelessWidget {
  const SkyRadioButtonGroup({
    required this.label,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.displayText,
    this.isRequired = false,
    this.spacing = 0,
    this.description,
    this.enabled = true,
    this.errorText,
    this.dense = true,
    this.contentPadding = EdgeInsets.zero,
    this.visualDensity = VisualDensity.compact,
    super.key,
  });

  final String label;
  final String? description;
  final List<T> options;
  final T? selectedValue;
  final ValueChanged<T> onChanged;
  final String Function(T)? displayText;
  final bool isRequired;
  final double spacing;
  final bool enabled;
  final String? errorText;
  final bool dense;
  final EdgeInsetsGeometry contentPadding;
  final VisualDensity visualDensity;

  static const double _labelFontSize = 12;
  static const double _descriptionFontSize = 12;
  static const double _optionFontSize = 14;
  static const double _lineHeight = 1.4;
  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<T>(
      groupValue: selectedValue,
      onChanged: (value) {
        if (!enabled) return;
        if (value != null) onChanged(value);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LABEL
          Row(
            children: [
              if (isRequired) ...[
                const Text(
                  '*',
                  style: TextStyle(
                    color: Color(0xFFD84639),
                    fontSize: _labelFontSize,
                    fontWeight: FontWeight.w600,
                    height: _lineHeight,
                  ),
                ),
                const SizedBox(width: 2),
              ],
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: _labelFontSize,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor90,
                    height: _lineHeight,
                  ),
                ),
              ),
            ],
          ),

          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: _descriptionFontSize,
                fontWeight: FontWeight.w400,
                color: AppColors.gray70,
                height: _lineHeight,
              ),
            ),
          ],

          const SizedBox(height: _gap),

          // OPTIONS
          ...options.map((option) {
            final optionText = displayText?.call(option) ?? option.toString();

            return Padding(
              padding: EdgeInsets.only(bottom: spacing),
              child: RadioListTile<T>(
                value: option,
                enabled: enabled,
                dense: dense,
                contentPadding: contentPadding,
                visualDensity: visualDensity,
                title: Text(
                  optionText,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: _optionFontSize,
                    fontWeight: FontWeight.w400,
                    color: enabled ? AppColors.textColor90 : AppColors.gray60,
                    height: _lineHeight,
                  ),
                ),
                selected: selectedValue == option,
              ),
            );
          }),

          if (errorText != null) ...[
            const SizedBox(height: 6),
            Text(
              errorText!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: _descriptionFontSize,
                fontWeight: FontWeight.w400,
                color: AppColors.error,
                height: _lineHeight,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
