import 'package:intl/intl.dart';

class ActivityDateUtils {
  ActivityDateUtils._();

  static final RegExp _isoDateRegex = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  // Single source of truth for Activity Date format (YYYY-MM-DD).
  static String normalizeDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(
      DateTime(date.year, date.month, date.day),
    );
  }

  static String today() {
    return normalizeDate(DateTime.now());
  }

  /// Validates both YYYY-MM-DD format and actual calendar date existence.
  static bool isValidFormat(String dateStr) {
    if (!_isoDateRegex.hasMatch(dateStr)) {
      return false;
    }

    final parts = dateStr.split('-');
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);

    if (year == null || month == null || day == null) {
      return false;
    }

    if (month < 1 || month > 12 || day < 1 || day > 31) {
      return false;
    }

    final candidate = DateTime(year, month, day);
    return candidate.year == year &&
        candidate.month == month &&
        candidate.day == day;
  }

  static DateTime parseDate(String dateStr) {
    if (!isValidFormat(dateStr)) {
      throw FormatException('Invalid activity date: $dateStr');
    }
    final parts = dateStr.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  static String addDays(String dateStr, int days) {
    final parsed = parseDate(dateStr);
    return normalizeDate(
      DateTime(parsed.year, parsed.month, parsed.day + days),
    );
  }

  static bool isFutureDate(String dateStr, String todayStr) {
    if (!isValidFormat(dateStr) || !isValidFormat(todayStr)) {
      return false;
    }
    return dateStr.compareTo(todayStr) > 0;
  }

  static int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }
}
