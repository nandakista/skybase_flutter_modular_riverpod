import 'package:flutter/material.dart';
import 'package:third_parties/utils.dart';

/// Extensions for DateTime operations.
extension DateFormatExtension on DateFormat {
  String formatByUtc(DateTime dateTime, bool isUtc, {bool toLocal = false}) {
    DateTime date = isUtc ? parseUtc(format(dateTime)) : dateTime;
    return DateFormat(pattern, locale).format(toLocal ? date.toLocal() : date);
  }
}

extension DateTimeExt on DateTime {
  /// Param [isUTC] indicate the source of DateTime
  /// if you set [isUTC] to true means that your date is UTC formatted and will convert to Local DateTime
  /// otherwise if you set [isUTC] false you will use the actual DateTime data
  ///
  /// Example :
  ///
  /// The date is 07:00 and you set isUTC = true <br>
  /// the result is 14:00
  String format([
    String format = 'dd MMM yyyy',
    String? locale,
    bool isUTC = false,
  ]) {
    // String local = LocaleHelper.currentLocaleCode;
    return DateFormat(format, locale).formatByUtc(this, isUTC, toLocal: true);
  }

  String toEEddMMMyyy({String? locale}) => format('EE, dd MMM yyyy', locale);

  String toHHmm({String? locale}) => format('HH:mm', locale);

  String toHHmmDot({String? locale}) => format('HH.mm', locale);

  String tohhmma({String? locale}) => format('hh:mm a', locale);

  String toEEEE({String? locale}) => format('EEEE', locale);

  String toddMMM({String? locale}) => format('dd MMM', locale);

  String toddMMMy({String? locale}) => format('dd MMM y', locale);

  String toyyyyMMdd({String? locale}) => format('yyyy-MM-dd', locale);

  String todMMMMyyyy({String? locale}) => format('d MMMM yyyy', locale);

  String toddMMyyyy({String? locale}) => format('dd-MM-yyyy', locale);

  String toMMMyyyy({String? locale}) => format('MMM, yyyy', locale);

  String toMMMMddyyyy({String? locale}) => format('MMMM dd, yyyy', locale);

  String toEEddMMMyyyy({String? locale}) => format('EE, dd MMM yyyy', locale);

  String toEEEEddMMMMyyyy({String? locale}) =>
      format('EEEE, dd MMMM yyyy', locale);

  String toddMMMyyy({String? locale}) => format('dd MMM yyy', locale);

  String toddMMMMyyy({String? locale}) => format('dd MMMM yyy', locale);

  String toMMMMyyy({String? locale}) => format('MMMM yyy', locale);

  String toddMMyyyHHmm({String? locale}) => format('dd/MM/yyyy, HH:mm', locale);

  String toddMMMyyyHHmm({String? locale}) =>
      format('dd MMM yyyy, HH:mm', locale);

  String toddMMMMyyyHHmm({String? locale}) =>
      format('dd MMMM yyyy, HH:mm', locale);

  String toddMMyyySlash({String? locale}) => format('dd/MM/yyyy', locale);

  String toddMMyyRaw({String? locale}) => format('ddMMyy', locale);

  String toddMMyy({String? locale}) => format('dd-MM-yy', locale);

  String toddMMMyy({String? locale}) => format('dd-MMM-yy', locale);

  String toddMMMyyyy({String? locale}) => format('dd-MMM-yyyy', locale);

  String get toTimestamp {
    int offsetMinutes = this.timeZoneOffset.inMinutes;
    String timeZoneOffset =
        "${offsetMinutes.isNegative ? '-' : '+'}"
        "${(offsetMinutes.abs() ~/ 60).toString().padLeft(2, '0')}"
        "${(offsetMinutes.abs() % 60).toString().padLeft(2, '0')}";

    return '${format('yyyy-MM-dd HH:mm:ss')}$timeZoneOffset';
  }

  String toyyyyMMddHHmmss({String? locale}) => format('yyyy-MM-dd HH:mm:ss', locale);

  String toddMMMyyyHHmmss({String? locale}) => format('dd-MMM-yyyy HH:mm:ss', locale);

  bool isSameDay(DateTime? input) {
    return (toLocal().day == input?.toLocal().day) &&
        (toLocal().month == input?.toLocal().month) &&
        (toLocal().year == input?.toLocal().year);
  }

  bool get isToday {
    final now = DateTime.now().toLocal();
    final input = toLocal();
    return now.day == input.day &&
        now.month == input.month &&
        now.year == input.year;
  }

  bool get isTomorrow {
    final yesterday = DateTime.now().toLocal().add(const Duration(days: 1));
    final input = toLocal();
    return yesterday.day == input.day &&
        yesterday.month == input.month &&
        yesterday.year == input.year;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().toLocal().subtract(
      const Duration(days: 1),
    );
    final input = toLocal();
    return yesterday.day == input.day &&
        yesterday.month == input.month &&
        yesterday.year == input.year;
  }

  bool get inLastWeek {
    final weekAgo = DateTime.now().toLocal().subtract(const Duration(days: 7));
    return toLocal().isAfter(weekAgo);
  }

  bool get inNextWeek {
    final weekAgo = DateTime.now().toLocal().add(const Duration(days: 7));
    return toLocal().isBefore(weekAgo) && isAfter(DateTime.now().toLocal());
  }

  bool get inThisYear {
    return toLocal().year == DateTime.now().toLocal().year;
  }

  bool isInRange(DateTime start, DateTime end) {
    return toLocal().isAfter(start.toLocal()) &&
        toLocal().isBefore(end.toLocal());
  }

  DateTime atTime(int hour, {int minutes = 0}) {
    return DateTime(year, month, day, hour, minutes);
  }

  String get dayAgo {
    if (isToday) {
      return 'txt_today';
    } else if (isYesterday) {
      return 'txt_yesterday';
    } else if (inLastWeek) {
      return toEEEE();
    } else if (inThisYear) {
      return toddMMM();
    } else {
      return toddMMMy();
    }
  }

  String timeAgo(BuildContext context) {
    if (isToday) {
      final now = DateTime.now();
      final diff = now.difference(this);

      if (diff.inMinutes < 1) {
        return 'txt_just_now';
      } else if (diff.inHours < 1) {
        return '${diff.inMinutes} ${'txt_minutes_ago'}';
      } else {
        return '${diff.inHours} ${'txt_hours_ago'}';
      }
    } else {
      return toddMMyyyHHmm();
    }
  }

  bool isBeforeThan({required DateTime date, int? days, int? hours}) {
    final deadline = date.subtract(
      Duration(hours: hours ?? 0, days: days ?? 0),
    );
    return isBefore(deadline);
  }

  bool isBeforeOrSame(DateTime other) {
    return isBefore(other) || isAtSameMomentAs(other);
  }

  /// Get start of day (00:00:00).
  DateTime get startOfDay => DateTime(year, month, day);

  /// Get end of day (23:59:59.999).
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
}

/// Extensions for nullable DateTime operations.
extension NullableDateTimeExtensions on DateTime? {
  /// Check if date is null or in the past.
  bool get isNullOrPast => this == null || this!.isBefore(DateTime.now());

  /// Check if date is not null and in the future.
  bool get isNotNullAndFuture => this != null && this!.isAfter(DateTime.now());
}
