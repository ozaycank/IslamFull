import 'package:equatable/equatable.dart';

/// Categories displayed in the upcoming religious days section.
enum ReligiousDayType { kandil, bayram, religiousDay }

/// A single verified religious day or multi-day holiday entry.
class ReligiousDayEvent extends Equatable {
  const ReligiousDayEvent({
    required this.id,
    required this.type,
    required this.titleKey,
    required this.startDate,
    required this.endDate,
    this.hijriDate,
    required this.isNightEvent,
  });

  final String id;
  final ReligiousDayType type;
  final String titleKey;

  /// Civil calendar date on which the event begins (local/calendar date only).
  final DateTime startDate;

  /// Civil calendar date on which the event ends (inclusive).
  final DateTime endDate;

  /// Official Hijri date string from the source table, if provided.
  final String? hijriDate;

  /// Whether the event is observed starting in the evening (kandil / blessed night).
  final bool isNightEvent;

  bool get isMultiDay =>
      startDate.year != endDate.year ||
      startDate.month != endDate.month ||
      startDate.day != endDate.day;

  /// True when the official source publishes a two-date night span (e.g. 11/12 Jan).
  bool get isDualNightDate => isNightEvent && isMultiDay;

  /// Inclusive number of civil dates spanned by [startDate]..[endDate].
  int get totalDays {
    final startUtc = DateTime.utc(
      startDate.year,
      startDate.month,
      startDate.day,
    );
    final endUtc = DateTime.utc(endDate.year, endDate.month, endDate.day);
    return endUtc.difference(startUtc).inDays + 1;
  }

  @override
  List<Object?> get props => [
    id,
    type,
    titleKey,
    startDate,
    endDate,
    hijriDate,
    isNightEvent,
  ];
}

/// Offline religious days calendar dataset bundled with the application.
class ReligiousDaysCalendar extends Equatable {
  const ReligiousDaysCalendar({
    required this.schemaVersion,
    required this.countryCode,
    required this.calendarSource,
    required this.coverageStart,
    required this.coverageEnd,
    required this.sourceUrls,
    required this.events,
  });

  final int schemaVersion;
  final String countryCode;
  final String calendarSource;
  final DateTime coverageStart;
  final DateTime coverageEnd;
  final List<String> sourceUrls;
  final List<ReligiousDayEvent> events;

  @override
  List<Object?> get props => [
    schemaVersion,
    countryCode,
    calendarSource,
    coverageStart,
    coverageEnd,
    sourceUrls,
    events,
  ];
}
