import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/weekly_prayer_schedule_provider.dart';
import 'package:islamfull/features/prayer/prayer_times/application/states/prayer_times_state.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_day.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_schedule.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_time.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/repositories/prayer_times_repository.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/value_objects/prayer_name.dart';
import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/prayer/shared/presentation/screens/prayer_home_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

const _istanbul = PrayerLocation(
  latitude: 41.0082,
  longitude: 28.9784,
  cityName: 'Istanbul',
  countryName: 'Türkiye',
  timezoneIdentifier: 'Europe/Istanbul',
);

PrayerDay _buildDay(DateTime date, {int minuteShift = 0}) {
  return PrayerDay(
    targetDate: date,
    hijriDateString: '${date.day} Ramadan 1448',
    prayerTimes: [
      PrayerTime(
        name: PrayerName.fajr,
        time: DateTime(date.year, date.month, date.day, 5, 10 + minuteShift),
      ),
      PrayerTime(
        name: PrayerName.sunrise,
        time: DateTime(date.year, date.month, date.day, 6, 40 + minuteShift),
      ),
      PrayerTime(
        name: PrayerName.dhuhr,
        time: DateTime(date.year, date.month, date.day, 13, 0),
      ),
      PrayerTime(
        name: PrayerName.asr,
        time: DateTime(date.year, date.month, date.day, 16, 20),
      ),
      PrayerTime(
        name: PrayerName.maghrib,
        time: DateTime(date.year, date.month, date.day, 19, 15 + minuteShift),
      ),
      PrayerTime(
        name: PrayerName.isha,
        time: DateTime(date.year, date.month, date.day, 20, 40 + minuteShift),
      ),
    ],
  );
}

class _FakePrayerTimesRepository implements PrayerTimesRepository {
  final Set<int> failOffsets;
  final DateTime baseDate;

  _FakePrayerTimesRepository({
    required this.baseDate,
    this.failOffsets = const <int>{},
  });

  @override
  Future<Result<PrayerDay, PrayerFailure>> getPrayerTimes(
    PrayerLocation location,
    DateTime targetDate,
  ) async {
    final diff = DateTime.utc(targetDate.year, targetDate.month, targetDate.day)
        .difference(DateTime.utc(baseDate.year, baseDate.month, baseDate.day))
        .inDays;
    if (failOffsets.contains(diff)) {
      return const ResultFailure(
        PrayerCalculationFailure('Simulated calculation error'),
      );
    }
    return Success(_buildDay(targetDate, minuteShift: diff));
  }

  @override
  Future<Result<PrayerDay, PrayerFailure>> refreshPrayerTimes(
    PrayerLocation location,
    DateTime targetDate,
  ) =>
      getPrayerTimes(location, targetDate);
}

class _StubLocationNotifier extends LocationNotifier {
  @override
  LocationState build() => const LocationState(
        status: LocationStatus.success,
        location: _istanbul,
      );
}

class _StubPrayerTimesNotifier extends PrayerTimesNotifier {
  final PrayerDay today;

  _StubPrayerTimesNotifier(this.today);

  @override
  PrayerTimesState build() => PrayerTimesState(
        isLoading: false,
        location: _istanbul,
        schedule: PrayerSchedule(
          yesterday: today,
          today: today,
          tomorrow: today,
        ),
      );
}

void main() {
  final baseDate = DateTime.utc(2027, 2, 10);

  setUp(() async {
    await getIt.reset();
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('weeklyPrayerScheduleProvider computes 7 consecutive offline days',
      () async {
    getIt.registerSingleton<PrayerTimesRepository>(
      _FakePrayerTimesRepository(baseDate: baseDate),
    );
    final today = _buildDay(baseDate);

    final container = ProviderContainer(
      overrides: [
        prayerTimesNotifierProvider.overrideWith(
          () => _StubPrayerTimesNotifier(today),
        ),
      ],
    );
    addTearDown(container.dispose);

    final days = await container.read(weeklyPrayerScheduleProvider.future);
    expect(days.length, 7);
    expect(days.first.targetDate, baseDate);
    expect(days.last.targetDate, baseDate.add(const Duration(days: 6)));
  });

  test('weeklyPrayerScheduleProvider skips a single failed day gracefully',
      () async {
    getIt.registerSingleton<PrayerTimesRepository>(
      _FakePrayerTimesRepository(
        baseDate: baseDate,
        failOffsets: const {3},
      ),
    );
    final today = _buildDay(baseDate);

    final container = ProviderContainer(
      overrides: [
        prayerTimesNotifierProvider.overrideWith(
          () => _StubPrayerTimesNotifier(today),
        ),
      ],
    );
    addTearDown(container.dispose);

    final days = await container.read(weeklyPrayerScheduleProvider.future);
    expect(days.length, 6);
  });

  testWidgets(
    'PrayerHomeScreen displays 7-day offline schedule and expands a future day cleanly across locales',
    (tester) async {
      getIt.registerSingleton<PrayerTimesRepository>(
        _FakePrayerTimesRepository(baseDate: baseDate),
      );
      final today = _buildDay(baseDate);

      for (final locale in const [Locale('tr'), Locale('en'), Locale('ar')]) {
        await tester.pumpWidget(
          ProviderScope(
            key: ValueKey('scope_${locale.languageCode}'),
            overrides: [
              locationNotifierProvider.overrideWith(_StubLocationNotifier.new),
              prayerTimesNotifierProvider.overrideWith(
                () => _StubPrayerTimesNotifier(today),
              ),
              prayerLiveStateProvider.overrideWithValue(
                PrayerLiveState(
                  nextPrayer: today.prayerTimes[2],
                  timeRemaining: const Duration(hours: 1, minutes: 5),
                ),
              ),
            ],
            child: MaterialApp(
              key: ValueKey('app_${locale.languageCode}'),
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: const PrayerHomeScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final l10n = AppLocalizations.of(
          tester.element(find.byType(PrayerHomeScreen)),
        )!;

        await tester.scrollUntilVisible(
          find.text(l10n.prayerWeeklyScheduleTitle),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text(l10n.prayerWeeklyScheduleTitle), findsOneWidget);

        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('weeklyPrayerDay_1')),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(
          find.byKey(const ValueKey('weeklyPrayerDay_1')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('weeklyPrayerDay_1')));
        await tester.pumpAndSettle();

        // Day +1 has minuteShift = 1 -> Fajr at 05:11
        expect(find.text('05:11'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
