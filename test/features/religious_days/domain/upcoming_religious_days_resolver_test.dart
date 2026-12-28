import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/religious_days/application/providers/religious_days_provider.dart';
import 'package:islamfull/features/religious_days/domain/entities/religious_day_event.dart';
import 'package:islamfull/features/religious_days/domain/services/upcoming_religious_days_resolver.dart';
import 'package:islamfull/features/religious_days/infrastructure/datasources/religious_days_local_data_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ReligiousDaysCalendar calendar;

  setUpAll(() async {
    calendar = await ReligiousDaysLocalDataSourceImpl().loadCalendar();
  });

  group('resolveUpcomingReligiousDays', () {
    test('resolves all three categories cleanly before 2027 starts', () {
      final summary = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2026, 12, 28, 15, 30),
      );

      expect(summary.isBeyondCoverage, isFalse);
      expect(summary.hasAnyUpcoming, isTrue);

      expect(summary.nextKandil!.event.id, 'mirac_kandili_2027_1448');
      expect(
        summary.nextKandil!.countdownKind,
        ReligiousDayCountdownKind.inDays,
      );
      expect(summary.nextKandil!.daysRemaining, 7);

      expect(summary.nextBayram!.event.id, 'ramazan_bayrami_2027_1448');
      expect(
        summary.nextBayram!.countdownKind,
        ReligiousDayCountdownKind.inDays,
      );
      expect(summary.nextBayram!.daysRemaining, 71);

      expect(
        summary.nextReligiousDay!.event.id,
        'ramazan_baslangici_2027_1448',
      );
      expect(
        summary.nextReligiousDay!.countdownKind,
        ReligiousDayCountdownKind.inDays,
      );
      expect(summary.nextReligiousDay!.daysRemaining, 42);
    });

    test('handles tomorrow, tonight, and rollover for single-date kandil', () {
      final dayBefore = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2027, 1, 3),
      );
      expect(dayBefore.nextKandil!.event.id, 'mirac_kandili_2027_1448');
      expect(
        dayBefore.nextKandil!.countdownKind,
        ReligiousDayCountdownKind.tomorrow,
      );
      expect(dayBefore.nextKandil!.daysRemaining, 1);

      final sameDay = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2027, 1, 4),
      );
      expect(sameDay.nextKandil!.event.id, 'mirac_kandili_2027_1448');
      expect(
        sameDay.nextKandil!.countdownKind,
        ReligiousDayCountdownKind.tonight,
      );
      expect(sameDay.nextKandil!.daysRemaining, 0);

      final nextDay = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2027, 1, 5),
      );
      expect(nextDay.nextKandil!.event.id, 'berat_kandili_2027_1448');
      expect(nextDay.nextKandil!.daysRemaining, 17);
    });

    test(
      'handles dual-date 2028 kandil without shifting the evening by a day',
      () {
        // Berat Kandili 2028: 11/12 Ocak (Salı/Çarşamba) -> starts Tuesday evening 11 Jan.
        final eve = resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: DateTime(2028, 1, 10),
        );
        expect(eve.nextKandil!.event.id, 'berat_kandili_2028_1449');
        expect(eve.nextKandil!.event.isDualNightDate, isTrue);
        expect(
          eve.nextKandil!.countdownKind,
          ReligiousDayCountdownKind.tomorrow,
        );

        final eveningDay = resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: DateTime(2028, 1, 11),
        );
        expect(eveningDay.nextKandil!.event.id, 'berat_kandili_2028_1449');
        expect(
          eveningDay.nextKandil!.countdownKind,
          ReligiousDayCountdownKind.tonight,
        );
        expect(eveningDay.nextKandil!.daysRemaining, 0);

        // Wednesday 12 Jan is after Tuesday/Wednesday night has passed.
        final followingDay = resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: DateTime(2028, 1, 12),
        );
        expect(followingDay.nextKandil!.event.id, 'kadir_gecesi_2028_1449');
        expect(followingDay.nextKandil!.daysRemaining, 41);
      },
    );

    test('marks single-day religious day as today on its exact date', () {
      final summary = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2027, 2, 8),
      );

      expect(
        summary.nextReligiousDay!.event.id,
        'ramazan_baslangici_2027_1448',
      );
      expect(
        summary.nextReligiousDay!.countdownKind,
        ReligiousDayCountdownKind.today,
      );
      expect(summary.nextReligiousDay!.daysRemaining, 0);
    });

    test(
      'keeps ongoing multi-day Bayram visible through every day of the holiday',
      () {
        for (var dayIndex = 0; dayIndex < 3; dayIndex++) {
          final summary = resolveUpcomingReligiousDays(
            calendar: calendar,
            referenceDate: DateTime(2027, 3, 9 + dayIndex),
          );
          expect(summary.nextBayram!.event.id, 'ramazan_bayrami_2027_1448');
          expect(
            summary.nextBayram!.countdownKind,
            ReligiousDayCountdownKind.ongoingBayram,
          );
          expect(summary.nextBayram!.currentBayramDay, dayIndex + 1);
          expect(summary.nextBayram!.totalBayramDays, 3);
        }

        final afterBayram = resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: DateTime(2027, 3, 12),
        );
        expect(afterBayram.nextBayram!.event.id, 'kurban_bayrami_2027_1448');
        expect(afterBayram.nextBayram!.daysRemaining, 65);

        // Verify 4th day of Kurban Bayramı as well.
        final kurbanDay4 = resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: DateTime(2027, 5, 19),
        );
        expect(kurbanDay4.nextBayram!.event.id, 'kurban_bayrami_2027_1448');
        expect(
          kurbanDay4.nextBayram!.countdownKind,
          ReligiousDayCountdownKind.ongoingBayram,
        );
        expect(kurbanDay4.nextBayram!.currentBayramDay, 4);
        expect(kurbanDay4.nextBayram!.totalBayramDays, 4);
      },
    );

    test('handles late-2028 partial coverage and post-2028 out-of-coverage gracefully', () {
      final late2028 = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2028, 12, 1),
      );
      expect(late2028.isBeyondCoverage, isFalse);
      expect(late2028.hasAnyUpcoming, isTrue);
      expect(late2028.nextKandil!.event.id, 'mirac_kandili_2028_1450');
      expect(late2028.nextBayram, isNull);
      expect(late2028.nextReligiousDay, isNull);

      final beyond = resolveUpcomingReligiousDays(
        calendar: calendar,
        referenceDate: DateTime(2029, 1, 1),
      );
      expect(beyond.isBeyondCoverage, isTrue);
      expect(beyond.hasAnyUpcoming, isFalse);
      expect(beyond.nextKandil, isNull);
      expect(beyond.nextBayram, isNull);
      expect(beyond.nextReligiousDay, isNull);
    });
  });

  test('religiousDaysReferenceDateProvider ignores per-second ticks within the same day', () {
    final tickProvider = StateProvider<DateTime>(
      (ref) => DateTime(2027, 1, 4, 10, 0, 0),
    );

    final container = ProviderContainer(
      overrides: [
        prayerTargetTimeProvider.overrideWith((ref) => ref.watch(tickProvider)),
      ],
    );
    addTearDown(container.dispose);

    var notifications = 0;
    container.listen<DateTime>(
      religiousDaysReferenceDateProvider,
      (_, __) => notifications++,
      fireImmediately: false,
    );

    expect(
      container.read(religiousDaysReferenceDateProvider),
      DateTime(2027, 1, 4),
    );

    // Advance seconds and hours within the same civil date: no notification.
    container.read(tickProvider.notifier).state = DateTime(
      2027,
      1,
      4,
      10,
      0,
      1,
    );
    expect(
      container.read(religiousDaysReferenceDateProvider),
      DateTime(2027, 1, 4),
    );
    container.read(tickProvider.notifier).state = DateTime(
      2027,
      1,
      4,
      23,
      59,
      59,
    );
    expect(
      container.read(religiousDaysReferenceDateProvider),
      DateTime(2027, 1, 4),
    );
    expect(notifications, 0);

    // Crossing midnight updates the reference date once.
    container.read(tickProvider.notifier).state = DateTime(2027, 1, 5, 0, 0, 0);
    expect(
      container.read(religiousDaysReferenceDateProvider),
      DateTime(2027, 1, 5),
    );
    expect(notifications, 1);
  });
}
