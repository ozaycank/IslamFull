import 'package:equatable/equatable.dart';

import '../entities/religious_day_event.dart';

/// Day-based countdown status for an upcoming or ongoing religious event.
enum ReligiousDayCountdownKind {
  today,
  tonight,
  tomorrow,
  inDays,
  ongoingBayram,
}

/// Resolved next or currently active event for a single religious-day category.
class UpcomingReligiousDay extends Equatable {
  const UpcomingReligiousDay({
    required this.event,
    required this.countdownKind,
    required this.daysRemaining,
    this.currentBayramDay,
    this.totalBayramDays,
  });

  final ReligiousDayEvent event;
  final ReligiousDayCountdownKind countdownKind;
  final int daysRemaining;

  /// 1-based day index while a multi-day Eid holiday is ongoing (e.g. Day 2 of 3).
  final int? currentBayramDay;
  final int? totalBayramDays;

  @override
  List<Object?> get props => [
    event,
    countdownKind,
    daysRemaining,
    currentBayramDay,
    totalBayramDays,
  ];
}

/// Resolved summary of the next Kandil/Blessed Night, Bayram, and Religious Day.
class UpcomingReligiousDaysSummary extends Equatable {
  const UpcomingReligiousDaysSummary({
    required this.referenceDate,
    required this.coverageStart,
    required this.coverageEnd,
    required this.calendarSource,
    required this.countryCode,
    required this.isBeyondCoverage,
    this.nextKandil,
    this.nextBayram,
    this.nextReligiousDay,
  });

  final DateTime referenceDate;
  final DateTime coverageStart;
  final DateTime coverageEnd;
  final String calendarSource;
  final String countryCode;

  /// True when [referenceDate] is after [coverageEnd].
  final bool isBeyondCoverage;

  final UpcomingReligiousDay? nextKandil;
  final UpcomingReligiousDay? nextBayram;
  final UpcomingReligiousDay? nextReligiousDay;

  bool get hasAnyUpcoming =>
      nextKandil != null || nextBayram != null || nextReligiousDay != null;

  @override
  List<Object?> get props => [
    referenceDate,
    coverageStart,
    coverageEnd,
    calendarSource,
    countryCode,
    isBeyondCoverage,
    nextKandil,
    nextBayram,
    nextReligiousDay,
  ];
}

/// Pure, deterministic resolver for the next upcoming or ongoing religious day
/// in each of the three primary categories based on the civil calendar date of
/// [referenceDate].
///
/// All day differences are computed in UTC date-only coordinates so daylight
/// saving time transitions never introduce off-by-one day errors.
UpcomingReligiousDaysSummary resolveUpcomingReligiousDays({
  required ReligiousDaysCalendar calendar,
  required DateTime referenceDate,
}) {
  final today = DateTime(
    referenceDate.year,
    referenceDate.month,
    referenceDate.day,
  );
  final todayUtc = _toUtcDate(today);
  final coverageEndUtc = _toUtcDate(calendar.coverageEnd);

  if (todayUtc.isAfter(coverageEndUtc)) {
    return UpcomingReligiousDaysSummary(
      referenceDate: today,
      coverageStart: calendar.coverageStart,
      coverageEnd: calendar.coverageEnd,
      calendarSource: calendar.calendarSource,
      countryCode: calendar.countryCode,
      isBeyondCoverage: true,
    );
  }

  final sortedEvents = List<ReligiousDayEvent>.of(calendar.events)
    ..sort((a, b) {
      final startCmp = _toUtcDate(a.startDate)
          .compareTo(_toUtcDate(b.startDate));
      if (startCmp != 0) return startCmp;
      final endCmp = _toUtcDate(a.endDate).compareTo(_toUtcDate(b.endDate));
      if (endCmp != 0) return endCmp;
      return a.id.compareTo(b.id);
    });

  return UpcomingReligiousDaysSummary(
    referenceDate: today,
    coverageStart: calendar.coverageStart,
    coverageEnd: calendar.coverageEnd,
    calendarSource: calendar.calendarSource,
    countryCode: calendar.countryCode,
    isBeyondCoverage: false,
    nextKandil: _resolveCategory(
      events: sortedEvents,
      type: ReligiousDayType.kandil,
      todayUtc: todayUtc,
    ),
    nextBayram: _resolveCategory(
      events: sortedEvents,
      type: ReligiousDayType.bayram,
      todayUtc: todayUtc,
    ),
    nextReligiousDay: _resolveCategory(
      events: sortedEvents,
      type: ReligiousDayType.religiousDay,
      todayUtc: todayUtc,
    ),
  );
}

/// Resolves countdown status for a single [event] relative to [referenceDate].
/// Returns `null` when [event] has already passed.
UpcomingReligiousDay? resolveEventCountdown({
  required ReligiousDayEvent event,
  required DateTime referenceDate,
}) {
  final todayUtc = _toUtcDate(referenceDate);
  final startUtc = _toUtcDate(event.startDate);
  final endUtc = _toUtcDate(event.endDate);

  if (event.type == ReligiousDayType.bayram) {
    if (todayUtc.isAfter(endUtc)) return null;

    if (!todayUtc.isBefore(startUtc)) {
      final currentDay = todayUtc.difference(startUtc).inDays + 1;
      final totalDays = endUtc.difference(startUtc).inDays + 1;
      return UpcomingReligiousDay(
        event: event,
        countdownKind: ReligiousDayCountdownKind.ongoingBayram,
        daysRemaining: 0,
        currentBayramDay: currentDay,
        totalBayramDays: totalDays,
      );
    }

    final days = startUtc.difference(todayUtc).inDays;
    return UpcomingReligiousDay(
      event: event,
      countdownKind: days == 1
          ? ReligiousDayCountdownKind.tomorrow
          : ReligiousDayCountdownKind.inDays,
      daysRemaining: days,
    );
  }

  if (event.isNightEvent) {
    // A kandil/blessed night begins on the evening of startDate (including
    // dual-date Diyanet entries such as 11/12 Ocak where Tuesday evening
    // connects into Wednesday dawn). Once the following civil day arrives,
    // that night has already passed.
    if (todayUtc.isAfter(startUtc)) return null;

    final days = startUtc.difference(todayUtc).inDays;
    if (days == 0) {
      return UpcomingReligiousDay(
        event: event,
        countdownKind: ReligiousDayCountdownKind.tonight,
        daysRemaining: 0,
      );
    }

    return UpcomingReligiousDay(
      event: event,
      countdownKind: days == 1
          ? ReligiousDayCountdownKind.tomorrow
          : ReligiousDayCountdownKind.inDays,
      daysRemaining: days,
    );
  }

  if (todayUtc.isAfter(endUtc)) return null;

  if (!todayUtc.isBefore(startUtc)) {
    return UpcomingReligiousDay(
      event: event,
      countdownKind: ReligiousDayCountdownKind.today,
      daysRemaining: 0,
    );
  }

  final days = startUtc.difference(todayUtc).inDays;
  return UpcomingReligiousDay(
    event: event,
    countdownKind: days == 1
        ? ReligiousDayCountdownKind.tomorrow
        : ReligiousDayCountdownKind.inDays,
    daysRemaining: days,
  );
}

UpcomingReligiousDay? _resolveCategory({
  required List<ReligiousDayEvent> events,
  required ReligiousDayType type,
  required DateTime todayUtc,
}) {
  for (final event in events) {
    if (event.type != type) continue;
    final resolved = resolveEventCountdown(
      event: event,
      referenceDate: todayUtc,
    );
    if (resolved != null) {
      return resolved;
    }
  }

  return null;
}

DateTime _toUtcDate(DateTime date) =>
    DateTime.utc(date.year, date.month, date.day);
