import 'package:design_system/src/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

/// Custom date picker dialog based on Figma design.
///
/// Features:
/// - Month/year dropdown selectors
/// - Navigation arrows
/// - Indonesian day abbreviations (Sn, Sl, Rb, Km, Jm, Sb, Mg)
/// - Selected date with blue background
/// - Current date with blue border
/// - Cancel and Confirm buttons
class SkyDatePickerDialog extends StatefulWidget {
  const SkyDatePickerDialog({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    this.cancelText,
    this.confirmText,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String? cancelText;
  final String? confirmText;

  @override
  State<SkyDatePickerDialog> createState() => _SkyDatePickerDialogState();
}

enum _PickerMode { date, month, year }

class _SkyDatePickerDialogState extends State<SkyDatePickerDialog> {
  late DateTime _selectedDate;
  late DateTime _focusedDate;
  _PickerMode _mode = _PickerMode.date;

  // Get localized month names based on current locale
  List<String> get _monthNames {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'id') {
      return const [
        'Januari',
        'Februari',
        'Maret',
        'April',
        'Mei',
        'Juni',
        'Juli',
        'Agustus',
        'September',
        'Oktober',
        'November',
        'Desember',
      ];
    } else {
      return const [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];
    }
  }

  // Get localized day abbreviations based on current locale
  List<String> get _dayAbbreviations {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'id') {
      // Indonesian day abbreviations (starting from Monday)
      return const [
        'Sn', // Senin
        'Sl', // Selasa
        'Rb', // Rabu
        'Km', // Kamis
        'Jm', // Jumat
        'Sb', // Sabtu
        'Mg', // Minggu
      ];
    } else {
      // English day abbreviations (starting from Monday)
      return const [
        'Mo', // Monday
        'Tu', // Tuesday
        'We', // Wednesday
        'Th', // Thursday
        'Fr', // Friday
        'Sa', // Saturday
        'Su', // Sunday
      ];
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _focusedDate = widget.initialDate;
  }

  void _onDaySelected(DateTime day) {
    setState(() {
      _selectedDate = day;
    });
  }

  void _navigateMonth(int direction) {
    setState(() {
      _focusedDate = DateTime(
        _focusedDate.year,
        _focusedDate.month + direction,
      );
    });
  }

  void _selectMonth(int month) {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, month);
      _mode = _PickerMode.date;
    });
  }

  void _selectYear(int year) {
    setState(() {
      _focusedDate = DateTime(year, _focusedDate.month);
      _mode = _PickerMode.date;
    });
  }

  void _showMonthPicker() {
    setState(() {
      // Toggle: if already in month mode, go back to date mode
      _mode = _mode == _PickerMode.month ? _PickerMode.date : _PickerMode.month;
    });
  }

  void _showYearPicker() {
    setState(() {
      // Toggle: if already in year mode, go back to date mode
      _mode = _mode == _PickerMode.year ? _PickerMode.date : _PickerMode.year;
    });
  }

  List<DateTime> _getDaysInMonth(DateTime month) {
    final firstDay = DateTime(month.year, month.month);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final daysInMonth = lastDay.day;

    // Get first day of week (Monday = 1, Sunday = 7)
    final firstDayOfWeek = firstDay.weekday == 7 ? 0 : firstDay.weekday;

    final days = <DateTime>[];

    // Add days from previous month
    final prevMonthLastDay = DateTime(month.year, month.month, 0).day;
    for (var i = firstDayOfWeek - 1; i >= 0; i--) {
      days.add(DateTime(month.year, month.month - 1, prevMonthLastDay - i));
    }

    // Add days from current month
    for (var i = 1; i <= daysInMonth; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    // Add days from next month to fill the grid
    final remainingDays = 42 - days.length; // 6 weeks * 7 days
    for (var i = 1; i <= remainingDays; i++) {
      days.add(DateTime(month.year, month.month + 1, i));
    }

    return days;
  }

  bool _isSameMonth(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final days = _getDaysInMonth(_focusedDate);
    final colors = context.appColors;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 400,
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with month/year selectors and navigation
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 12, 0),
              child: _buildHeader(),
            ),
            // Divider between header and calendar
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              height: 1,
              color: colors.gray20,
            ),
            // Content based on mode
            Flexible(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_mode == _PickerMode.date) ...[
                        const SizedBox(height: 16),
                        // Day headers
                        _buildDayHeaders(),
                        const SizedBox(height: 8),
                        // Calendar grid
                        _buildCalendarGrid(days, now),
                      ] else if (_mode == _PickerMode.month) ...[
                        const SizedBox(height: 16),
                        // Month picker grid
                        _buildMonthPicker(),
                      ] else if (_mode == _PickerMode.year) ...[
                        const SizedBox(height: 16),
                        // Year picker grid
                        _buildYearPicker(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Action buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
              child: _buildActionButtons(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: _buildSelectorButton(
            text: _monthNames[_focusedDate.month - 1],
            onTap: _showMonthPicker,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          flex: 2,
          child: _buildSelectorButton(
            text: '${_focusedDate.year}',
            onTap: _showYearPicker,
          ),
        ),
        if (_mode == _PickerMode.date) ...[
          const SizedBox(width: 4),
          _buildNavigationButton(
            icon: Icons.chevron_left,
            onTap: () => _navigateMonth(-1),
          ),
          const SizedBox(width: 4),
          _buildNavigationButton(
            icon: Icons.chevron_right,
            onTap: () => _navigateMonth(1),
          ),
        ],
      ],
    );
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(color: colors.gray20),
        ),
        child: Icon(icon, size: 16, color: colors.textColor90),
      ),
    );
  }

  Widget _buildDayHeaders() {
    final typography = context.appTypography;
    final colors = context.appColors;
    return Row(
      children: _dayAbbreviations.map((day) {
        return Expanded(
          child: Center(
            child: Text(
              day,
              style: typography.labelLargeRegular.copyWith(
                color: colors.textColor90,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendarGrid(List<DateTime> days, DateTime now) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return SizedBox(
      height: 240, // Fixed height to prevent overflow: 6 rows * 40px
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: days.length,
        itemBuilder: (context, index) {
          final day = days[index];
          final isCurrentMonth = _isSameMonth(day, _focusedDate);
          final isSelected = _isSameDay(day, _selectedDate);
          final isToday = _isSameDay(day, now);
          final isInRange =
              day.isAfter(widget.firstDate.subtract(const Duration(days: 1))) &&
              !widget.lastDate.isBefore(day);

          return GestureDetector(
            onTap: isInRange ? () => _onDaySelected(day) : null,
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : Colors.transparent,
                border: isToday && !isSelected
                    ? Border.all(color: colors.primary)
                    : null,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: isSelected
                    ? FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${day.day}',
                          style: typography.bodyMediumRegular.copyWith(
                            fontWeight: isSelected || isToday
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: isSelected
                                ? colors.white
                                : (isToday
                                      ? colors.primary
                                      : (!isInRange
                                            ? colors.textColor40
                                            : (isCurrentMonth
                                                  ? colors.textColor90
                                                  : colors.textColor40))),
                          ),
                        ),
                      )
                    : Text(
                        '${day.day}',
                        style: typography.bodyMediumRegular.copyWith(
                          fontWeight: isSelected || isToday
                              ? FontWeight.w600
                              : isInRange
                              ? FontWeight.w500
                              : FontWeight.w400,
                          color: isSelected
                              ? colors.white
                              : (isToday
                                    ? colors.primary
                                    : (!isInRange
                                          ? colors.gray40
                                          : (isCurrentMonth
                                                ? colors.textColor90
                                                : colors.textColor40))),
                        ),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSelectorButton({
    required String text,
    required VoidCallback onTap,
  }) {
    final typography = context.appTypography;
    final colors = context.appColors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: typography.bodyMediumRegular.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textColor90,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                textAlign: TextAlign.left,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, size: 20, color: colors.textColor90),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthPicker() {
    final colors = context.appColors;
    final typography = context.appTypography;

    return SizedBox(
      height: 200, // Fixed height to prevent overflow: 4 rows * ~50px
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 2.5,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          final month = index + 1;
          final isSelected =
              month == _focusedDate.month &&
              _focusedDate.year == widget.initialDate.year;
          return GestureDetector(
            onTap: () => _selectMonth(month),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? colors.primary : Colors.transparent,
                border: Border.all(
                  color: isSelected ? colors.primary : colors.gray20,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  _monthNames[index],
                  style: typography.bodyMediumRegular.copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? colors.white : colors.textColor90,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildYearPicker() {
    final colors = context.appColors;
    final typography = context.appTypography;

    // Group years into pages of 12
    final currentPage = (_focusedDate.year - widget.firstDate.year) ~/ 12;
    final startYear = widget.firstDate.year + (currentPage * 12);
    final endYear = (startYear + 11).clamp(
      widget.firstDate.year,
      widget.lastDate.year,
    );
    final pageYears = List.generate(
      (endYear - startYear + 1).clamp(0, 12),
      (index) => startYear + index,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Year navigation header
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: startYear > widget.firstDate.year
                    ? () {
                        setState(() {
                          _focusedDate = DateTime(startYear - 12);
                        });
                      }
                    : null,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: startYear > widget.firstDate.year
                      ? colors.textColor90
                      : colors.textColor40,
                ),
              ),
              Text(
                '$startYear - $endYear',
                style: typography.bodyLargeRegular.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: colors.textColor90,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: endYear < widget.lastDate.year
                    ? () {
                        setState(() {
                          _focusedDate = DateTime(startYear + 12);
                        });
                      }
                    : null,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: endYear < widget.lastDate.year
                      ? colors.textColor90
                      : colors.textColor40,
                ),
              ),
            ],
          ),
        ),
        // Year grid
        SizedBox(
          height: 200, // Fixed height to prevent overflow: 4 rows * ~50px
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 2.5,
            ),
            itemCount: pageYears.length,
            itemBuilder: (context, index) {
              final year = pageYears[index];
              final isSelected = year == _focusedDate.year;
              return GestureDetector(
                onTap: () => _selectYear(year),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colors.primary
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? colors.primary
                          : colors.gray20,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '$year',
                      style: typography.bodyMediumRegular.copyWith(
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected ? colors.white : colors.textColor90,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final colors = context.appColors;
    final typography = context.appTypography;

    return Row(
      children: [
        // Cancel button
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              side: BorderSide(color: colors.gray20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              widget.cancelText ?? 'Batal',
              style: typography.bodyMediumRegular.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textColor90,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Confirm button
        Expanded(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(_selectedDate),
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.primary,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              widget.confirmText ?? 'Konfirmasi',
              style: typography.bodyMediumRegular.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
