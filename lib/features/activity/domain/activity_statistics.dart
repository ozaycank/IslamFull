import 'package:equatable/equatable.dart';

import '../utils/activity_date_utils.dart';
import 'activity_models.dart';
import 'activity_prayer_type.dart';

class ActivityStatistics extends Equatable {
  final int currentStreak;
  final double last7DaysCompletion;
  final int last7DaysQuran;

  const ActivityStatistics({
    required this.currentStreak,
    required this.last7DaysCompletion,
    required this.last7DaysQuran,
  });

  @override
  List<Object?> get props =>
      [currentStreak, last7DaysCompletion, last7DaysQuran];
}

class ActivityStatisticsCalculator {
  ActivityStatisticsCalculator._();

  // Pure logic, zero UI dependencies. Calculates deterministic statistics.
  static ActivityStatistics calculate(
    List<DailyActivity> records,
    String todayStr,
  ) {
    if (records.isEmpty) {
      return const ActivityStatistics(
        currentStreak: 0,
        last7DaysCompletion: 0.0,
        last7DaysQuran: 0,
      );
    }

    // Convert list to map for O(1) lookups
    final recordMap = {for (var r in records) r.date: r};

    var streak = 0;
    var dateCursor = ActivityDateUtils.parseDate(todayStr);

    // Check if today is active
    if (_isActive(recordMap[todayStr])) {
      streak++;
    }

    // Look backward continuously starting from yesterday
    dateCursor = DateTime(
      dateCursor.year,
      dateCursor.month,
      dateCursor.day - 1,
    );

    while (true) {
      final key = ActivityDateUtils.normalizeDate(dateCursor);
      if (_isActive(recordMap[key])) {
        streak++;
        dateCursor = DateTime(
          dateCursor.year,
          dateCursor.month,
          dateCursor.day - 1,
        );
      } else {
        break;
      }
    }

    // Calculate 7-day trailing stats
    var totalPrayers = 0;
    var completedPrayers = 0;
    var quranDays = 0;

    var cursor7 = ActivityDateUtils.parseDate(todayStr);
    for (var i = 0; i < 7; i++) {
      final key = ActivityDateUtils.normalizeDate(cursor7);
      final dayRecord = recordMap[key];

      totalPrayers += 5;

      if (dayRecord != null) {
        completedPrayers += dayRecord.completedPrayerCount;
        if (dayRecord.quranReadingOccurred) quranDays++;
      }

      cursor7 = DateTime(cursor7.year, cursor7.month, cursor7.day - 1);
    }

    final completion = totalPrayers > 0 ? (completedPrayers / totalPrayers) : 0.0;

    return ActivityStatistics(
      currentStreak: streak,
      last7DaysCompletion: completion,
      last7DaysQuran: quranDays,
    );
  }

  static bool _isActive(DailyActivity? activity) {
    if (activity == null) return false;
    return activity.hasAnyRecordedActivity;
  }
}

enum ActivityInsightsPeriod {
  week(7),
  month(30);

  final int days;

  const ActivityInsightsPeriod(this.days);
}

/// One visual point in a weekly (daily) or monthly (4-week) trend bar view.
class ActivityTrendPoint extends Equatable {
  /// ISO start date (`YYYY-MM-DD`) of this bucket.
  final String startDate;

  /// Number of calendar days represented by this bucket (1 for week, 7-8 for month).
  final int bucketDays;

  /// Number of days in this bucket that have at least one recorded item.
  final int recordedDays;

  /// Total recorded worship items across the bucket (prayers + core + custom).
  final int recordedItems;

  /// Maximum possible items across the recorded days in this bucket.
  final int possibleItemsOnRecordedDays;

  const ActivityTrendPoint({
    required this.startDate,
    required this.bucketDays,
    required this.recordedDays,
    required this.recordedItems,
    required this.possibleItemsOnRecordedDays,
  });

  bool get hasRecord => recordedDays > 0;

  double get fillRatio {
    if (!hasRecord || possibleItemsOnRecordedDays <= 0) {
      return 0.0;
    }
    return (recordedItems / possibleItemsOnRecordedDays).clamp(0.0, 1.0);
  }

  @override
  List<Object?> get props => [
        startDate,
        bucketDays,
        recordedDays,
        recordedItems,
        possibleItemsOnRecordedDays,
      ];
}

/// Honest, non-punitive worship analytics computed strictly from recorded days.
///
/// Unrecorded days are counted transparently as [unrecordedDaysCount] and are
/// never treated as missed prayers when averaging recorded days.
class ActivityPeriodInsights extends Equatable {
  final ActivityInsightsPeriod period;
  final int periodDays;
  final int recordedDaysCount;
  final int previousPeriodRecordedDaysCount;
  final int totalRecordedPrayers;
  final int previousPeriodRecordedPrayers;
  final Map<ActivityPrayerType, int> prayerBreakdown;
  final int quranDaysCount;
  final int dhikrDaysCount;
  final int fastingDaysCount;
  final Map<String, int> customHabitDaysCount;
  final List<ActivityTrendPoint> trendPoints;

  const ActivityPeriodInsights({
    required this.period,
    required this.periodDays,
    required this.recordedDaysCount,
    required this.previousPeriodRecordedDaysCount,
    required this.totalRecordedPrayers,
    required this.previousPeriodRecordedPrayers,
    required this.prayerBreakdown,
    required this.quranDaysCount,
    required this.dhikrDaysCount,
    required this.fastingDaysCount,
    required this.customHabitDaysCount,
    required this.trendPoints,
  });

  int get unrecordedDaysCount => periodDays - recordedDaysCount;

  bool get hasRecordedData => recordedDaysCount > 0;

  /// Average recorded prayers per recorded day (0.0 when no day was recorded).
  double get averagePrayersPerRecordedDay =>
      recordedDaysCount > 0 ? totalRecordedPrayers / recordedDaysCount : 0.0;

  int get recordedDaysDelta =>
      recordedDaysCount - previousPeriodRecordedDaysCount;

  int get recordedPrayersDelta =>
      totalRecordedPrayers - previousPeriodRecordedPrayers;

  @override
  List<Object?> get props => [
        period,
        periodDays,
        recordedDaysCount,
        previousPeriodRecordedDaysCount,
        totalRecordedPrayers,
        previousPeriodRecordedPrayers,
        prayerBreakdown,
        quranDaysCount,
        dhikrDaysCount,
        fastingDaysCount,
        customHabitDaysCount,
        trendPoints,
      ];
}

class ActivityInsightsCalculator {
  ActivityInsightsCalculator._();

  static ActivityPeriodInsights calculate({
    required List<DailyActivity> records,
    required String todayStr,
    required ActivityInsightsPeriod period,
    List<CustomWorshipHabit> activeHabits = const [],
  }) {
    final recordMap = <String, DailyActivity>{
      for (final r in records)
        if (r.hasAnyRecordedActivity) r.date: r,
    };

    final activeHabitIds = activeHabits
        .where((h) => !h.isArchived)
        .map((h) => h.id)
        .toList();
    final dailyMaxItems =
        ActivityPrayerType.values.length + 3 + activeHabitIds.length;

    final days = period.days;
    final today = ActivityDateUtils.parseDate(todayStr);

    var recordedDaysCount = 0;
    var totalRecordedPrayers = 0;
    var quranDaysCount = 0;
    var dhikrDaysCount = 0;
    var fastingDaysCount = 0;

    final prayerBreakdown = <ActivityPrayerType, int>{
      for (final prayer in ActivityPrayerType.values) prayer: 0,
    };
    final customHabitDaysCount = <String, int>{
      for (final habitId in activeHabitIds) habitId: 0,
    };

    // Current period dates in chronological order (oldest -> today).
    final periodDates = List<String>.generate(
      days,
      (index) => ActivityDateUtils.normalizeDate(
        DateTime(today.year, today.month, today.day - (days - 1 - index)),
      ),
    );

    for (final dateStr in periodDates) {
      final day = recordMap[dateStr];
      if (day == null) {
        continue;
      }

      recordedDaysCount++;
      totalRecordedPrayers += day.completedPrayerCount;

      for (final prayer in ActivityPrayerType.values) {
        if (day.completedPrayers[prayer] == true) {
          prayerBreakdown[prayer] = (prayerBreakdown[prayer] ?? 0) + 1;
        }
      }

      if (day.quranReadingOccurred) quranDaysCount++;
      if (day.dhikrOccurred) dhikrDaysCount++;
      if (day.fastingOccurred) fastingDaysCount++;

      for (final habitId in activeHabitIds) {
        if (day.completedCustomHabits[habitId] == true) {
          customHabitDaysCount[habitId] =
              (customHabitDaysCount[habitId] ?? 0) + 1;
        }
      }
    }

    // Previous equal-length period immediately before the current window.
    var previousRecordedDaysCount = 0;
    var previousRecordedPrayers = 0;
    for (var i = 0; i < days; i++) {
      final prevDateStr = ActivityDateUtils.normalizeDate(
        DateTime(today.year, today.month, today.day - days - i),
      );
      final day = recordMap[prevDateStr];
      if (day == null) {
        continue;
      }
      previousRecordedDaysCount++;
      previousRecordedPrayers += day.completedPrayerCount;
    }

    final trendPoints = _buildTrendPoints(
      period: period,
      periodDates: periodDates,
      recordMap: recordMap,
      activeHabitIds: activeHabitIds,
      dailyMaxItems: dailyMaxItems,
    );

    return ActivityPeriodInsights(
      period: period,
      periodDays: days,
      recordedDaysCount: recordedDaysCount,
      previousPeriodRecordedDaysCount: previousRecordedDaysCount,
      totalRecordedPrayers: totalRecordedPrayers,
      previousPeriodRecordedPrayers: previousRecordedPrayers,
      prayerBreakdown: Map.unmodifiable(prayerBreakdown),
      quranDaysCount: quranDaysCount,
      dhikrDaysCount: dhikrDaysCount,
      fastingDaysCount: fastingDaysCount,
      customHabitDaysCount: Map.unmodifiable(customHabitDaysCount),
      trendPoints: List.unmodifiable(trendPoints),
    );
  }

  static List<ActivityTrendPoint> _buildTrendPoints({
    required ActivityInsightsPeriod period,
    required List<String> periodDates,
    required Map<String, DailyActivity> recordMap,
    required List<String> activeHabitIds,
    required int dailyMaxItems,
  }) {
    if (period == ActivityInsightsPeriod.week) {
      return periodDates.map((dateStr) {
        final day = recordMap[dateStr];
        if (day == null) {
          return ActivityTrendPoint(
            startDate: dateStr,
            bucketDays: 1,
            recordedDays: 0,
            recordedItems: 0,
            possibleItemsOnRecordedDays: 0,
          );
        }
        return ActivityTrendPoint(
          startDate: dateStr,
          bucketDays: 1,
          recordedDays: 1,
          recordedItems: day.totalRecordedCount(activeHabitIds: activeHabitIds),
          possibleItemsOnRecordedDays: dailyMaxItems,
        );
      }).toList();
    }

    // 30 days grouped into 4 chronological buckets: 7, 7, 8, 8 days.
    const bucketSizes = [7, 7, 8, 8];
    final points = <ActivityTrendPoint>[];
    var cursor = 0;

    for (final size in bucketSizes) {
      final slice = periodDates.sublist(cursor, cursor + size);
      cursor += size;

      var recordedDays = 0;
      var recordedItems = 0;

      for (final dateStr in slice) {
        final day = recordMap[dateStr];
        if (day != null) {
          recordedDays++;
          recordedItems +=
              day.totalRecordedCount(activeHabitIds: activeHabitIds);
        }
      }

      points.add(
        ActivityTrendPoint(
          startDate: slice.first,
          bucketDays: size,
          recordedDays: recordedDays,
          recordedItems: recordedItems,
          possibleItemsOnRecordedDays: recordedDays * dailyMaxItems,
        ),
      );
    }

    return points;
  }
}
