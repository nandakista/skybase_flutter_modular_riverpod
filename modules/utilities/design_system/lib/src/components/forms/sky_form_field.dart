/* Created by
   Varcant
   nanda.kista@gmail.com
*/

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_parties/riverpod.dart';

class SkyFormField extends ConsumerWidget {
  final String label;
  final String? labelText;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final IconData? icon;
  final Widget? suffix;
  final int? maxLength, maxLines;
  final VoidCallback? onTap;
  final bool isRequired;
  final String? Function(String?)? validator;
  final List<FormFieldValidator<String>>? validators;
  final List<TextInputFormatter>? inputFormatters;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? hintColor;
  final bool readOnly;
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final String? errorText;
  final String? initialValue;
  final Widget? prefix;
  final bool disableBorder;
  final bool? enabled;
  final InputBorder? disabledBorder;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextInputAction? textInputAction;

  const SkyFormField({
    super.key,
    required this.label,
    this.labelText,
    this.hint,
    this.maxLength,
    this.maxLines = 1,
    this.onTap,
    this.suffix,
    this.isRequired = false,
    this.validator,
    this.validators,
    this.controller,
    this.keyboardType,
    this.icon,
    this.backgroundColor,
    this.textColor = AppColors.textColor40,
    this.hintColor = AppColors.textColor40,
    this.inputFormatters,
    this.onSubmitted,
    this.initialValue,
    this.onChanged,
    this.readOnly = false,
    this.errorText,
    this.enabled,
    this.disableBorder = false,
    this.prefix,
    this.disabledBorder,
    this.style,
    this.hintStyle,
    this.textInputAction,
  });

  /// Creates a prefix icon widget
  static Widget prefixIcon(IconData icon, {Color? color, double? size}) {
    return Builder(
      builder: (context) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(
          icon,
          color: color ?? context.appColors.textColor40,
          size: size ?? 24,
        ),
      ),
    );
  }

  /// Creates a suffix icon widget
  static Widget suffixIcon(
    IconData icon, {
    Color? color,
    double? size,
    VoidCallback? onTap,
  }) {
    return Builder(
      builder: (context) {
        final iconWidget = Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(
            icon,
            color: color ?? context.appColors.textColor40,
            size: size ?? 24,
          ),
        );

        if (onTap != null) {
          return GestureDetector(onTap: onTap, child: iconWidget);
        }

        return iconWidget;
      },
    );
  }

  /// Creates a prefix text widget (e.g., "Rp", "$")
  static Widget prefixText(String text, {TextStyle? style}) {
    return Builder(
      builder: (context) {
        return BoxWidget(
          enableShadow: false,
          margin: const EdgeInsets.only(right: 4, left: 1),
          color: context.appColors.gray10,
          padding: const EdgeInsets.symmetric(vertical: 12.5, horizontal: 8),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(6),
            bottomLeft: Radius.circular(6),
          ),
          child: Text(
            text,
            style: context.appTypography.bodyMediumRegular.copyWith(
              color: context.appColors.textColor60,
            ),
          ),
        );
      },
    );
  }

  /// Creates a suffix text widget (e.g., "kg", "ekor")
  static Widget suffixText(String text, {TextStyle? style}) {
    return Builder(
      builder: (context) => Text(
        text,
        style:
            style ??
            context.appTypography.bodyLargeSemibold.copyWith(
              color: context.appColors.textColor90,
            ),
      ),
    );
  }

  /// Creates a prefix SVG icon widget from assets
  static Widget prefixSvg(String assetPath, {Color? color, double? size}) {
    return PrimaryImage(src: assetPath, size: size ?? 24, color: color);
  }

  /// Creates a suffix SVG icon widget from assets
  static Widget suffixSvg(
    String assetPath, {
    Color? color,
    double? size,
    VoidCallback? onTap,
  }) {
    return PrimaryImage(
      src: assetPath,
      size: size ?? 24,
      color: color,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    List<TextInputFormatter> formatters = [];
    formatters.add(LengthLimitingTextInputFormatter(maxLength));
    if (inputFormatters != null) {
      formatters.addAll(inputFormatters!);
    }

    /// Make controller and initial value can initialize in the same time
    if (controller != null && controller?.text == '' && initialValue != null) {
      controller?.text = initialValue.toString();
    }

    return Column(
      children: [
        Row(
          children: [
            if (isRequired) ...[
              const Text(
                '*',
                style: TextStyle(
                  color: Color(0xFFD84639), // Error color
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const SizedBox(width: 2),
            ],
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor90,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          enabled: enabled,
          onTap: onTap,
          readOnly: readOnly,
          onEditingComplete: () => FocusScope.of(context).nextFocus(),
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          maxLines: maxLines,
          initialValue: (controller == null) ? initialValue : null,
          onFieldSubmitted: onSubmitted,
          onChanged: onChanged,
          textInputAction: textInputAction,
          decoration: InputDecoration(
            filled: true,
            fillColor: backgroundColor,
            hintStyle:
                hintStyle ??
                context.appTypography.bodyMediumRegular.copyWith(
                  color: hintColor ?? context.appColors.textColor30,
                ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 14,
            ),
            isDense: true,
            border: disableBorder ? InputBorder.none : null,
            focusedBorder: disableBorder ? InputBorder.none : null,
            disabledBorder: disabledBorder,
            prefixIcon: (prefix != null)
                ? prefix
                : (icon != null)
                ? Icon(icon, size: 25)
                : null,
            prefixIconConstraints: prefix != null
                ? const BoxConstraints()
                : null,
            suffixIcon: suffix,
            suffixIconConstraints: suffix != null
                ? const BoxConstraints()
                : null,
            errorText: errorText,
            hintText: hint,
            labelText: (labelText != null) ? labelText : null,
            floatingLabelStyle: TextStyle(color: textColor),
            labelStyle: context.appTypography.bodyMediumRegular.copyWith(
              color: hintColor,
            ),
          ),
          style: style ?? context.appTypography.bodyMediumRegular,
          validator:
              validator ??
              Validator.list([
                if (isRequired)
                  Validator.required(
                    err: locale.translations.form.errorRequired,
                  ),
                ...?validators,
              ]),
          inputFormatters: formatters,
        ),
      ],
    );
  }
}

class SkyPasswordFormField extends ConsumerWidget {
  final String label;
  final String? labelText;
  final String? hint;
  final TextEditingController? controller;
  final IconData? icon;
  final Widget? suffix;
  final VoidCallback? onPress;
  final int? maxLength;
  final String? Function(String?)? onSaved;
  final String? Function(String?)? onChanged;
  final String? Function(String?)? onSubmit;
  final bool isRequired;
  final String? Function(String?)? validator;
  final List<FormFieldValidator<String>>? validators;
  final String? errorText;
  final bool hiddenText;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? hintColor;
  final String? initialValue;
  final TextStyle? style;
  final Widget? prefix;
  final bool disableBorder;
  final bool? enabled;
  final InputBorder? disabledBorder;
  final TextInputAction? textInputAction;

  const SkyPasswordFormField({
    super.key,
    required this.label,
    required this.hint,
    this.validator,
    this.controller,
    this.labelText,
    this.onPress,
    this.suffix,
    this.errorText,
    this.hiddenText = true,
    this.onSaved,
    this.onChanged,
    this.isRequired = true,
    this.validators,
    this.icon,
    this.backgroundColor,
    this.textColor = AppColors.primary,
    this.hintColor = AppColors.textColor40,
    this.maxLength,
    this.onSubmit,
    this.initialValue,
    this.style,
    this.disableBorder = false,
    this.enabled,
    this.disabledBorder,
    this.prefix,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    if (controller != null && controller?.text == '' && initialValue != null) {
      controller?.text = initialValue.toString();
    }
    return Column(
      children: [
        Row(
          children: [
            if (isRequired) ...[
              const Text(
                '*',
                style: TextStyle(
                  color: Color(0xFFD84639), // Error color
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const SizedBox(width: 2),
            ],
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor90,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          onEditingComplete: () => FocusScope.of(context).nextFocus(),
          controller: controller,
          initialValue: (controller == null) ? initialValue : null,
          textInputAction: textInputAction,
          decoration: InputDecoration(
            filled: true,
            fillColor: backgroundColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 14,
            ),
            isDense: true,
            border: disableBorder ? InputBorder.none : null,
            focusedBorder: disableBorder ? InputBorder.none : null,
            disabledBorder: disabledBorder,
            errorText: errorText,
            prefixIcon: (prefix != null)
                ? prefix
                : (icon != null)
                ? Icon(icon, size: 25)
                : null,
            prefixIconConstraints: prefix != null
                ? const BoxConstraints()
                : null,
            suffixIcon: suffix,
            suffixIconConstraints: suffix != null
                ? const BoxConstraints()
                : null,
            hintText: hint,
            labelText: (labelText != null) ? labelText : null,
            floatingLabelStyle: TextStyle(color: textColor),
            labelStyle: context.appTypography.bodyMediumRegular.copyWith(
              color: hintColor,
            ),
            hintStyle: context.appTypography.bodyMediumRegular.copyWith(
              color: hintColor,
            ),
          ),
          obscureText: hiddenText,
          maxLength: maxLength,
          onChanged: onChanged,
          onSaved: onSaved,
          onTap: onPress,
          onFieldSubmitted: onSubmit,
          validator:
              validator ??
              Validator.list([
                if (isRequired)
                  Validator.required(
                    err: locale.translations.form.errorRequired,
                  ),
                ...?validators,
              ]),
          style: style ?? context.appTypography.bodyMediumRegular,
        ),
      ],
    );
  }
}
