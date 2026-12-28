// ignore_for_file: avoid_relative_lib_imports
import 'package:flutter_test/flutter_test.dart';
import '../../../../lib/features/activity/domain/activity_models.dart';
import '../../../../lib/features/activity/domain/activity_prayer_type.dart';
import '../../../../lib/features/activity/domain/activity_statistics.dart';

void main() {
  group('ActivityStatisticsCalculator Tests', () {
    test('Empty records return zeroed statistics', () {
      final stats = ActivityStatisticsCalculator.calculate([], '2026-08-30');

      expect(stats.currentStreak, 0);
      expect(stats.last7DaysCompletion, 0.0);
      expect(stats.last7DaysQuran, 0);
    });

    test('Streak calculates correctly for continuous days including today', () {
      final records = [
        const DailyActivity(date: '2026-08-30', quranReadingOccurred: true),
        const DailyActivity(
          date: '2026-08-29',
          completedPrayers: {ActivityPrayerType.fajr: true},
        ),
        const DailyActivity(date: '2026-08-28', quranReadingOccurred: true),
      ];

      final stats =
          ActivityStatisticsCalculator.calculate(records, '2026-08-30');

      expect(stats.currentStreak, 3);
    });

    test(
        'Streak calculates correctly if today is inactive but yesterday was active',
        () {
      final records = [
        const DailyActivity(
          date: '2026-08-29',
          completedPrayers: {ActivityPrayerType.fajr: true},
        ),
        const DailyActivity(
          date: '2026-08-28',
          completedPrayers: {ActivityPrayerType.dhuhr: true},
        ),
      ];

      final stats =
          ActivityStatisticsCalculator.calculate(records, '2026-08-30');

      expect(stats.currentStreak, 2);
    });

    test('Streak breaks correctly on missed day', () {
      final records = [
        const DailyActivity(date: '2026-08-30', quranReadingOccurred: true),
        const DailyActivity(date: '2026-08-29', quranReadingOccurred: true),
        const DailyActivity(date: '2026-08-27', quranReadingOccurred: true),
      ];

      final stats =
          ActivityStatisticsCalculator.calculate(records, '2026-08-30');

      expect(stats.currentStreak, 2);
    });

    test('7-Day completion handles mixed prayer counts properly', () {
      final records = [
        const DailyActivity(
          date: '2026-08-30',
          completedPrayers: {
            ActivityPrayerType.fajr: true,
            ActivityPrayerType.dhuhr: true,
          },
        ),
        const DailyActivity(
          date: '2026-08-29',
          completedPrayers: {
            ActivityPrayerType.asr: true,
            ActivityPrayerType.maghrib: true,
            ActivityPrayerType.isha: true,
          },
        ),
      ];

      final stats =
          ActivityStatisticsCalculator.calculate(records, '2026-08-30');

      expect(stats.last7DaysCompletion, 5 / 35);
    });
  });

  group('ActivityInsightsCalculator Tests', () {
    test('Returns empty honest insights when no records exist', () {
      final insights = ActivityInsightsCalculator.calculate(
        records: const [],
        todayStr: '2026-08-30',
        period: ActivityInsightsPeriod.week,
      );

      expect(insights.hasRecordedData, isFalse);
      expect(insights.recordedDaysCount, 0);
      expect(insights.unrecordedDaysCount, 7);
      expect(insights.averagePrayersPerRecordedDay, 0.0);
      expect(insights.trendPoints, hasLength(7));
      expect(insights.trendPoints.every((p) => !p.hasRecord), isTrue);
    });

    test(
        'Calculates averages strictly over recorded days without penalizing unrecorded days',
        () {
      const habits = [
        CustomWorshipHabit(
          id: 'h_duha',
          title: 'Duha',
          icon: ActivityHabitIcon.sun,
        ),
      ];

      final records = [
        const DailyActivity(
          date: '2026-08-30',
          completedPrayers: {
            ActivityPrayerType.fajr: true,
            ActivityPrayerType.dhuhr: true,
            ActivityPrayerType.asr: true,
            ActivityPrayerType.maghrib: true,
            ActivityPrayerType.isha: true,
          },
          quranReadingOccurred: true,
          dhikrOccurred: true,
          completedCustomHabits: {'h_duha': true},
        ),
        const DailyActivity(
          date: '2026-08-28',
          completedPrayers: {
            ActivityPrayerType.fajr: true,
            ActivityPrayerType.dhuhr: true,
            ActivityPrayerType.asr: true,
          },
          fastingOccurred: true,
        ),
        // Previous 7-day period (Aug 17 - Aug 23): 1 recorded day
        const DailyActivity(
          date: '2026-08-20',
          completedPrayers: {ActivityPrayerType.fajr: true},
        ),
        // Empty record must be ignored as unrecorded
        const DailyActivity(date: '2026-08-29'),
      ];

      final weekly = ActivityInsightsCalculator.calculate(
        records: records,
        todayStr: '2026-08-30',
        period: ActivityInsightsPeriod.week,
        activeHabits: habits,
      );

      expect(weekly.recordedDaysCount, 2);
      expect(weekly.unrecordedDaysCount, 5);
      expect(weekly.totalRecordedPrayers, 8);
      // 8 prayers across 2 recorded days = 4.0 (NOT 8/7!)
      expect(weekly.averagePrayersPerRecordedDay, 4.0);
      expect(weekly.previousPeriodRecordedDaysCount, 1);
      expect(weekly.recordedDaysDelta, 1);
      expect(weekly.quranDaysCount, 1);
      expect(weekly.dhikrDaysCount, 1);
      expect(weekly.fastingDaysCount, 1);
      expect(weekly.prayerBreakdown[ActivityPrayerType.fajr], 2);
      expect(weekly.prayerBreakdown[ActivityPrayerType.isha], 1);
      expect(weekly.customHabitDaysCount['h_duha'], 1);
      expect(weekly.trendPoints, hasLength(7));
      expect(weekly.trendPoints.last.hasRecord, isTrue);
      expect(weekly.trendPoints.last.recordedItems, 8);
    });

    test('Groups 30-day monthly period into 4 chronological trend buckets', () {
      final records = [
        const DailyActivity(
          date: '2026-08-30',
          completedPrayers: {ActivityPrayerType.fajr: true},
        ),
        const DailyActivity(
          date: '2026-08-05',
          quranReadingOccurred: true,
        ),
      ];

      final monthly = ActivityInsightsCalculator.calculate(
        records: records,
        todayStr: '2026-08-30',
        period: ActivityInsightsPeriod.month,
      );

      expect(monthly.periodDays, 30);
      expect(monthly.recordedDaysCount, 2);
      expect(monthly.trendPoints, hasLength(4));
      final bucketTotalDays = monthly.trendPoints
          .fold<int>(0, (sum, point) => sum + point.bucketDays);
      expect(bucketTotalDays, 30);
      expect(monthly.trendPoints.first.recordedDays, 1);
      expect(monthly.trendPoints.last.recordedDays, 1);
    });
  });
}
