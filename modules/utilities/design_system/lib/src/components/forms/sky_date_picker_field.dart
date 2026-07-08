import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/utils.dart';

enum SkyDatePickerMode { date, time, dateTime }

class SkyDatePickerField extends StatefulWidget {
  const SkyDatePickerField({
    required this.label,
    required this.selectedDate,
    required this.onDateSelected,
    this.isRequired = false,
    this.pickerMode = SkyDatePickerMode.date,
    this.firstDate,
    this.lastDate,
    this.initialTime,
    this.dateFormat,
    this.timeFormat,
    this.dateTimeFormat,
    this.hintText,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.padding,
    this.validator,
    super.key,
  });

  /// Field label
  final String label;

  /// Currently selected date/time
  final DateTime? selectedDate;

  /// Callback when date/time is selected
  final ValueChanged<DateTime?> onDateSelected;

  /// Whether the field is required
  final bool isRequired;

  /// Picker mode (date, time, or dateTime)
  final SkyDatePickerMode pickerMode;

  /// First selectable date (for date picker)
  final DateTime? firstDate;

  /// Last selectable date (for date picker)
  final DateTime? lastDate;

  /// Initial time for time picker
  final TimeOfDay? initialTime;

  /// Custom date format pattern
  final String? dateFormat;

  /// Custom time format pattern
  final String? timeFormat;

  /// Custom date-time format pattern
  final String? dateTimeFormat;

  /// Hint text when no value is selected
  final String? hintText;

  /// Error text to display
  final String? errorText;

  /// Whether the field is enabled
  final bool enabled;

  /// Whether the field is read-only
  final bool readOnly;

  /// Custom onTap handler (overrides default picker behavior)
  final VoidCallback? onTap;

  /// Padding inside the field
  final EdgeInsetsGeometry? padding;

  /// Validator function
  final String? Function(DateTime?)? validator;

  @override
  State<SkyDatePickerField> createState() => _SkyDatePickerFieldState();
}

class _SkyDatePickerFieldState extends State<SkyDatePickerField> {
  bool _isPickerOpen = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with required indicator
        Row(
          children: [
            if (widget.isRequired) ...[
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
                widget.label,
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

        // Date/Time Field
        InkWell(
          onTap: widget.enabled && !widget.readOnly
              ? (widget.onTap ?? _handleTap)
              : null,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding:
                widget.padding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: widget.enabled ? AppColors.white : AppColors.gray05,
              border: Border.all(
                color: widget.errorText != null
                    ? const Color(0xFFD84639)
                    : AppColors.gray20,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                // Calendar/Time Icon
                Icon(
                  _getIcon(),
                  size: 20,
                  color: widget.enabled ? AppColors.gray70 : AppColors.gray40,
                ),
                const SizedBox(width: 12),

                // Value or Hint Text
                Expanded(
                  child: Text(
                    _getDisplayValue(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: widget.selectedDate != null
                          ? AppColors.textColor90
                          : AppColors.gray70,
                      height: 1.4,
                    ),
                  ),
                ),

                // Chevron Icon
                if (widget.enabled && !widget.readOnly) ...[
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: AppColors.gray70,
                  ),
                ],
              ],
            ),
          ),
        ),

        // Error Text
        if (widget.errorText != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.errorText!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFFD84639),
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }

  IconData _getIcon() {
    switch (widget.pickerMode) {
      case SkyDatePickerMode.date:
        return Icons.calendar_month;
      case SkyDatePickerMode.time:
        return Icons.access_time;
      case SkyDatePickerMode.dateTime:
        return Icons.calendar_month;
    }
  }

  String _getDisplayValue() {
    if (widget.selectedDate == null) {
      return widget.hintText ?? _getDefaultHint();
    }

    final formatter = _getFormatter();
    return formatter.format(widget.selectedDate!);
  }

  String _getDefaultHint() {
    switch (widget.pickerMode) {
      case SkyDatePickerMode.date:
        return 'Pilih Tanggal';
      case SkyDatePickerMode.time:
        return 'Pilih Waktu';
      case SkyDatePickerMode.dateTime:
        return 'Pilih Tanggal & Waktu';
    }
  }

  DateFormat _getFormatter() {
    switch (widget.pickerMode) {
      case SkyDatePickerMode.date:
        return DateFormat(widget.dateFormat ?? 'dd/MM/yyyy');
      case SkyDatePickerMode.time:
        return DateFormat(widget.timeFormat ?? 'HH:mm');
      case SkyDatePickerMode.dateTime:
        return DateFormat(widget.dateTimeFormat ?? 'dd/MM/yyyy HH:mm');
    }
  }

  Future<void> _handleTap() async {
    if (_isPickerOpen || !mounted) return;

    setState(() {
      _isPickerOpen = true;
    });

    try {
      DateTime? result;

      switch (widget.pickerMode) {
        case SkyDatePickerMode.date:
          result = await _showDatePicker();
        case SkyDatePickerMode.time:
          result = await _showTimePicker();
        case SkyDatePickerMode.dateTime:
          result = await _showDateTimePicker();
      }

      if (result != null && mounted) {
        widget.onDateSelected(result);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPickerOpen = false;
        });
      }
    }
  }

  Future<DateTime?> _showDatePicker() async {
    final date = await DialogHelper.show(
      context: context,
      child: SkyDatePickerDialog(
        initialDate: widget.selectedDate ?? DateTime.now(),
        firstDate: widget.firstDate ?? DateTime(1900),
        lastDate: widget.lastDate ?? DateTime(2100),
      ),
    );

    if (date != null) {
      // Preserve existing time if any
      final existingTime = widget.selectedDate;
      return DateTime(
        date.year,
        date.month,
        date.day,
        existingTime?.hour ?? 0,
        existingTime?.minute ?? 0,
      );
    }

    return null;
  }

  Future<DateTime?> _showTimePicker() async {
    final time = await showTimePicker(
      context: context,
      initialTime: widget.selectedDate != null
          ? TimeOfDay.fromDateTime(widget.selectedDate!)
          : (widget.initialTime ?? TimeOfDay.now()),
    );

    if (time != null) {
      // Preserve existing date
      final baseDate = widget.selectedDate ?? DateTime.now();
      return DateTime(
        baseDate.year,
        baseDate.month,
        baseDate.day,
        time.hour,
        time.minute,
      );
    }

    return null;
  }

  Future<DateTime?> _showDateTimePicker() async {
    // Show date picker first
    final date = await _showDatePicker();
    if (date == null || !mounted) return null;

    // Then show time picker
    final time = await showTimePicker(
      context: context,
      initialTime: widget.selectedDate != null
          ? TimeOfDay.fromDateTime(widget.selectedDate!)
          : (widget.initialTime ?? TimeOfDay.now()),
    );

    if (time != null) {
      return DateTime(date.year, date.month, date.day, time.hour, time.minute);
    }

    return null;
  }
}
