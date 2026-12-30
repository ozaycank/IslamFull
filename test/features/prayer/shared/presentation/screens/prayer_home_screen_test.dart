import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import 'package:islamfull/features/prayer/prayer_times/application/states/prayer_times_state.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_day.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_schedule.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_time.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/value_objects/prayer_name.dart';
import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/prayer/shared/presentation/screens/prayer_home_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _StubLocationNotifier extends LocationNotifier {
  final LocationState initial;

  _StubLocationNotifier(this.initial);

  @override
  LocationState build() => initial;
}

class _StubPrayerTimesNotifier extends PrayerTimesNotifier {
  final PrayerTimesState initial;

  _StubPrayerTimesNotifier(this.initial);

  @override
  PrayerTimesState build() => initial;
}

void main() {
  const istanbul = PrayerLocation(
    latitude: 41.0082,
    longitude: 28.9784,
    cityName: 'Istanbul',
    countryName: 'Türkiye',
    timezoneIdentifier: 'Europe/Istanbul',
  );

  PrayerSchedule sampleSchedule() {
    final day = PrayerDay(
      targetDate: DateTime.utc(2026, 9, 18),
      hijriDateString: '6 Rabi al-Thani 1448',
      prayerTimes: [
        PrayerTime(name: PrayerName.fajr, time: DateTime(2026, 9, 18, 5, 10)),
        PrayerTime(
          name: PrayerName.sunrise,
          time: DateTime(2026, 9, 18, 6, 40),
        ),
        PrayerTime(name: PrayerName.dhuhr, time: DateTime(2026, 9, 18, 13, 0)),
        PrayerTime(name: PrayerName.asr, time: DateTime(2026, 9, 18, 16, 20)),
        PrayerTime(
          name: PrayerName.maghrib,
          time: DateTime(2026, 9, 18, 19, 15),
        ),
        PrayerTime(name: PrayerName.isha, time: DateTime(2026, 9, 18, 20, 40)),
      ],
    );
    return PrayerSchedule(yesterday: day, today: day, tomorrow: day);
  }

  Widget buildApp({
    required Locale locale,
    required PrayerTimesState prayerState,
    required LocationState locationState,
    PrayerLiveState? liveState,
  }) {
    return ProviderScope(
      overrides: [
        locationNotifierProvider.overrideWith(
          () => _StubLocationNotifier(locationState),
        ),
        prayerTimesNotifierProvider.overrideWith(
          () => _StubPrayerTimesNotifier(prayerState),
        ),
        if (liveState != null)
          prayerLiveStateProvider.overrideWithValue(liveState),
      ],
      child: MaterialApp(
        key: ValueKey(locale.languageCode),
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
    );
  }

  testWidgets(
      'renders prayer schedule, live countdown, and guide shortcut cleanly across EN, TR, AR',
      (tester) async {
    final schedule = sampleSchedule();
    final live = PrayerLiveState(
      nextPrayer: schedule.today.prayerTimes[2],
      timeRemaining: const Duration(hours: 1, minutes: 25, seconds: 9),
    );

    for (final locale in const [Locale('en'), Locale('tr'), Locale('ar')]) {
      await tester.pumpWidget(
        buildApp(
          locale: locale,
          locationState: const LocationState(
            status: LocationStatus.success,
            location: istanbul,
          ),
          prayerState: PrayerTimesState(
            isLoading: false,
            location: istanbul,
            schedule: schedule,
          ),
          liveState: live,
        ),
      );
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(PrayerHomeScreen)),
      )!;
      expect(find.textContaining('Istanbul'), findsOneWidget);
      expect(find.textContaining('01:25:09'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('prayerTasbihShortcut')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(l10n.tasbihTitle), findsOneWidget);
      expect(find.text(l10n.tasbihShortcutDesc), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text(l10n.prayerGuideShortcutDesc),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(l10n.prayerGuideTitle), findsWidgets);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets(
      'navigates to Tasbih route when tapping Tasbih shortcut button on Prayer tab',
      (tester) async {
    final schedule = sampleSchedule();
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const PrayerHomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.tasbih,
          builder: (_, __) => const Scaffold(
            body: Text('TASBIH_ROUTE_DEST'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationNotifierProvider.overrideWith(
            () => _StubLocationNotifier(
              const LocationState(
                status: LocationStatus.success,
                location: istanbul,
              ),
            ),
          ),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                isLoading: false,
                location: istanbul,
                schedule: schedule,
              ),
            ),
          ),
          prayerLiveStateProvider.overrideWithValue(
            PrayerLiveState(
              nextPrayer: schedule.today.prayerTimes[2],
              timeRemaining: const Duration(hours: 1, minutes: 25),
            ),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('tr'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('prayerTasbihShortcut')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const ValueKey('prayerTasbihShortcut')));
    await tester.pumpAndSettle();

    expect(find.text('TASBIH_ROUTE_DEST'), findsOneWidget);
  });

  testWidgets(
      'localizes locationStorageUnavailable and coordinateAcquisitionFailed error codes without leaking raw English fallback',
      (tester) async {
    for (final code in const [
      'locationStorageUnavailable',
      'coordinateAcquisitionFailed',
    ]) {
      await tester.pumpWidget(
        buildApp(
          locale: const Locale('tr'),
          locationState: const LocationState(),
          prayerState: PrayerTimesState(
            isLoading: false,
            failure: PrayerLocationFailure('RAW_FALLBACK_MESSAGE', code: code),
          ),
          liveState: const PrayerLiveState(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('RAW_FALLBACK_MESSAGE'), findsNothing);
      expect(tester.takeException(), isNull);
    }
  });
}
