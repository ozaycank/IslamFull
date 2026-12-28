import '../../domain/entities/religious_day_event.dart';

/// Strict JSON parser for the offline religious days calendar asset.
class ReligiousDaysCalendarParser {
  ReligiousDaysCalendarParser._();

  static final RegExp _isoDatePattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  static ReligiousDaysCalendar parseCalendar(Map<String, dynamic> json) {
    final schemaVersion = (json['schemaVersion'] as num?)?.toInt();
    if (schemaVersion == null || schemaVersion < 1) {
      throw const FormatException('Invalid or missing schemaVersion.');
    }

    final countryCode = (json['countryCode'] as String?)?.trim() ?? '';
    if (countryCode.isEmpty) {
      throw const FormatException('Missing countryCode.');
    }

    final calendarSource = (json['calendarSource'] as String?)?.trim() ?? '';
    if (calendarSource.isEmpty) {
      throw const FormatException('Missing calendarSource.');
    }

    final coverageStart = parseIsoDate(
      json['coverageStart']?.toString(),
      fieldName: 'coverageStart',
    );
    final coverageEnd = parseIsoDate(
      json['coverageEnd']?.toString(),
      fieldName: 'coverageEnd',
    );
    if (coverageEnd.isBefore(coverageStart)) {
      throw const FormatException('coverageEnd cannot precede coverageStart.');
    }

    final rawSourceUrls = json['sourceUrls'];
    final sourceUrls = rawSourceUrls is List
        ? rawSourceUrls
              .map((item) => item.toString().trim())
              .where((url) => url.isNotEmpty)
              .toList(growable: false)
        : const <String>[];

    final rawEvents = json['events'];
    if (rawEvents is! List) {
      throw const FormatException('Missing or invalid events list.');
    }

    final seenIds = <String>{};
    final events = <ReligiousDayEvent>[];
    for (final rawItem in rawEvents) {
      if (rawItem is! Map<String, dynamic>) {
        throw const FormatException('Each event entry must be a JSON object.');
      }
      final event = parseEvent(rawItem);
      if (!seenIds.add(event.id)) {
        throw FormatException('Duplicate religious day event id: ${event.id}');
      }
      events.add(event);
    }

    events.sort((a, b) {
      final startCmp = a.startDate.compareTo(b.startDate);
      if (startCmp != 0) return startCmp;
      final endCmp = a.endDate.compareTo(b.endDate);
      if (endCmp != 0) return endCmp;
      return a.id.compareTo(b.id);
    });

    return ReligiousDaysCalendar(
      schemaVersion: schemaVersion,
      countryCode: countryCode,
      calendarSource: calendarSource,
      coverageStart: coverageStart,
      coverageEnd: coverageEnd,
      sourceUrls: sourceUrls,
      events: List<ReligiousDayEvent>.unmodifiable(events),
    );
  }

  static ReligiousDayEvent parseEvent(Map<String, dynamic> json) {
    final id = (json['id'] as String?)?.trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Event id cannot be empty.');
    }

    final type = _parseType(json['type']?.toString());

    final titleKey = (json['titleKey'] as String?)?.trim() ?? '';
    if (titleKey.isEmpty) {
      throw FormatException('Event titleKey cannot be empty for $id.');
    }

    final startDate = parseIsoDate(
      json['startDate']?.toString(),
      fieldName: 'startDate ($id)',
    );
    final endDate = parseIsoDate(
      json['endDate']?.toString(),
      fieldName: 'endDate ($id)',
    );
    if (endDate.isBefore(startDate)) {
      throw FormatException('endDate cannot precede startDate for $id.');
    }

    final rawHijri = (json['hijriDate'] as String?)?.trim();
    final hijriDate = (rawHijri == null || rawHijri.isEmpty) ? null : rawHijri;

    final isNightEvent = json['isNightEvent'];
    if (isNightEvent is! bool) {
      throw FormatException('isNightEvent must be a bool for $id.');
    }

    return ReligiousDayEvent(
      id: id,
      type: type,
      titleKey: titleKey,
      startDate: startDate,
      endDate: endDate,
      hijriDate: hijriDate,
      isNightEvent: isNightEvent,
    );
  }

  static DateTime parseIsoDate(String? raw, {required String fieldName}) {
    if (raw == null) {
      throw FormatException('Missing ISO date for $fieldName.');
    }

    final match = _isoDatePattern.firstMatch(raw.trim());
    if (match == null) {
      throw FormatException('Invalid ISO date "$raw" for $fieldName.');
    }

    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);

    final parsed = DateTime(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      throw FormatException(
        'Non-existent calendar date "$raw" for $fieldName.',
      );
    }

    return parsed;
  }

  static ReligiousDayType _parseType(String? raw) {
    switch (raw?.trim()) {
      case 'kandil':
        return ReligiousDayType.kandil;
      case 'bayram':
        return ReligiousDayType.bayram;
      case 'religious_day':
        return ReligiousDayType.religiousDay;
      default:
        throw FormatException('Unsupported religious day type: $raw');
    }
  }
}
