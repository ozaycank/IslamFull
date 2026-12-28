// ignore_for_file: avoid_relative_lib_imports

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/features/home/presentation/screens/home_screen.dart';
import 'package:islamfull/features/menu/application/preferences_provider.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import 'package:islamfull/features/prayer/prayer_times/application/states/prayer_times_state.dart';
import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/quran/application/providers/quran_progress_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_progress_state.dart';
import 'package:islamfull/features/quran/application/states/quran_state.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_bookmark_repository.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_repository.dart';
import 'package:islamfull/features/qurban/application/qurban_season_provider.dart';
import 'package:islamfull/features/qurban/domain/qurban_season_state.dart';
import 'package:islamfull/features/ramadan/application/ramadan_day_provider.dart';
import 'package:islamfull/features/ramadan/domain/ramadan_day_state.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_time.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/value_objects/prayer_name.dart';

class FakeLocationNotifier extends LocationNotifier {
  final LocationState initialState;

  FakeLocationNotifier([
    this.initialState = const LocationState(
      status: LocationStatus.success,
      location: PrayerLocation(
        latitude: 41.0,
        longitude: 28.0,
        cityName: 'Istanbul',
        countryName: 'Turkey',
        timezoneIdentifier: 'Europe/Istanbul',
      ),
    ),
  ]);

  @override
  LocationState build() => initialState;
}

class FakePrayerTimesNotifier extends PrayerTimesNotifier {
  @override
  PrayerTimesState build() => const PrayerTimesState(
        isLoading: false,
        failure: PrayerCalculationFailure(
          'Network error',
        ),
        location: PrayerLocation(
          latitude: 41.0,
          longitude: 28.0,
          cityName: 'Istanbul',
          countryName: 'Turkey',
          timezoneIdentifier: 'Europe/Istanbul',
        ),
      );
}

class FakeQuranProgressNotifier extends QuranProgressNotifier {
  @override
  QuranProgressState build() => const QuranProgressState(
        isLoading: false,
        lastRead: null,
      );
}

class FakeQuranNotifier extends QuranNotifier {
  @override
  QuranState build() => const QuranState(
        isLoading: false,
        surahs: [],
        searchQuery: '',
      );
}

class FakeReligiousProgressConsentNotifier
    extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() {
    return const ReligiousProgressConsentState(
      granted: false,
    );
  }
}

class FakeQuranRepository implements QuranRepository {
  @override
  Future<List<Surah>> getSurahs() async => [];

  @override
  Future<Surah> getSurahDetail(
    int surahNumber,
  ) async {
    throw UnimplementedError();
  }

  @override
  dynamic noSuchMethod(
    Invocation invocation,
  ) =>
      super.noSuchMethod(
        invocation,
      );
}

class FakeQuranBookmarkRepository implements QuranBookmarkRepository {
  @override
  dynamic noSuchMethod(
    Invocation invocation,
  ) {
    if (invocation.memberName.toString().contains('Stream') ||
        invocation.memberName.toString().contains('watch')) {
      return const Stream.empty();
    }

    return [];
  }
}

void main() {
  setUp(() async {
    final getIt = GetIt.instance;

    await getIt.reset();

    getIt.registerSingleton<QuranRepository>(
      FakeQuranRepository(),
    );

    getIt.registerSingleton<QuranBookmarkRepository>(
      FakeQuranBookmarkRepository(),
    );
  });

  Widget buildTestableWidget(
    Widget widget, {
    required List<Override> overrides,
    Locale locale = const Locale('en'),
  }) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        home: widget,
      ),
    );
  }

  List<Override> baseOverrides({
    LocationState? locationState,
    RamadanDayState ramadanState = const RamadanDayState.outsideRamadan(),
    QurbanSeasonState qurbanState = const QurbanSeasonState.outsideSeason(),
    PrayerLiveState liveState = const PrayerLiveState(
      nextPrayer: null,
      timeRemaining: Duration.zero,
    ),
  }) {
    return [
      religiousProgressConsentProvider.overrideWith(
        FakeReligiousProgressConsentNotifier.new,
      ),
      locationNotifierProvider.overrideWith(
        () => locationState == null
            ? FakeLocationNotifier()
            : FakeLocationNotifier(locationState),
      ),
      prayerTimesNotifierProvider.overrideWith(
        () => FakePrayerTimesNotifier(),
      ),
      quranProgressNotifierProvider.overrideWith(
        () => FakeQuranProgressNotifier(),
      ),
      quranNotifierProvider.overrideWith(
        () => FakeQuranNotifier(),
      ),
      prayerLiveStateProvider.overrideWith(
        (ref) => liveState,
      ),
      prayerTargetTimeProvider.overrideWithValue(
        DateTime.utc(
          2026,
          9,
          24,
          10,
        ),
      ),
      ramadanDayProvider.overrideWithValue(
        ramadanState,
      ),
      qurbanSeasonProvider.overrideWithValue(
        qurbanState,
      ),

      // This test verifies Home rendering rather than persisted preferences.
      showDailyVerseSettingProvider.overrideWithValue(true),
    ];
  }

  testWidgets(
    'Home displays location and failsafe prayer states safely',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            overrides: baseOverrides(),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.textContaining(
            'Istanbul',
          ),
          findsOneWidget,
        );

        expect(
          find.text('Ramadan'),
          findsNothing,
        );

        expect(
          find.text('Qurban'),
          findsNothing,
        );
      });
    },
  );

  testWidgets(
    'Home displays Ramadan shortcut only during Ramadan',
    (tester) async {
      final ramadanState = RamadanDayState(
        phase: RamadanDayPhase.fasting,
        targetNow: DateTime.utc(
          2026,
          2,
          19,
          12,
        ),
        hijriDateString: '1447-9-1',
        imsakTime: DateTime.utc(
          2026,
          2,
          19,
          5,
        ),
        iftarTime: DateTime.utc(
          2026,
          2,
          19,
          18,
        ),
        tomorrowImsakTime: DateTime.utc(
          2026,
          2,
          20,
          5,
        ),
        timeRemaining: const Duration(hours: 6),
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            overrides: baseOverrides(
              ramadanState: ramadanState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Ramadan'),
          findsOneWidget,
        );

        expect(
          find.text('Until Iftar'),
          findsOneWidget,
        );

        expect(
          find.text('06:00:00'),
          findsOneWidget,
        );

        expect(
          find.text('Qurban'),
          findsNothing,
        );
      });
    },
  );

  testWidgets(
    'Home displays Qurban shortcut only during Dhul Hijjah season',
    (tester) async {
      const qurbanState = QurbanSeasonState(
        phase: QurbanSeasonPhase.firstEightDays,
        targetNow: null,
        hijriDateString: '1448-12-3',
        dhulHijjahDay: 3,
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            overrides: baseOverrides(
              qurbanState: qurbanState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Qurban'),
          findsOneWidget,
        );

        expect(
          find.text('Dhul Hijjah · Day 3'),
          findsOneWidget,
        );

        expect(
          find.text('Ramadan'),
          findsNothing,
        );
      });
    },
  );

  testWidgets(
    'Home displays Arafah context in the Qurban shortcut',
    (tester) async {
      const qurbanState = QurbanSeasonState(
        phase: QurbanSeasonPhase.arafah,
        hijriDateString: '1448-12-9',
        dhulHijjahDay: 9,
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            overrides: baseOverrides(
              qurbanState: qurbanState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Qurban'),
          findsOneWidget,
        );

        expect(
          find.text('Day of Arafah'),
          findsOneWidget,
        );
      });
    },
  );

  testWidgets(
    'Home clamps negative prayer countdown and remains responsive with large text',
    (tester) async {
      final nextPrayer = PrayerTime(
        name: PrayerName.dhuhr,
        time: DateTime.utc(
          2026,
          9,
          24,
          12,
        ),
      );

      await tester.runAsync(
        () async {
          await tester.pumpWidget(
            buildTestableWidget(
              const MediaQuery(
                data: MediaQueryData(
                  textScaler: TextScaler.linear(
                    2,
                  ),
                ),
                child: SizedBox(
                  width: 320,
                  child: HomeScreen(),
                ),
              ),
              overrides: baseOverrides(
                liveState: PrayerLiveState(
                  nextPrayer: nextPrayer,
                  timeRemaining: const Duration(
                    seconds: -5,
                  ),
                ),
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(
            tester.takeException(),
            isNull,
          );

          expect(
            find.textContaining(
              '00:00',
            ),
            findsOneWidget,
          );
        },
      );
    },
  );

  testWidgets(
    'Home displays Eid day context in the Qurban shortcut',
    (tester) async {
      const qurbanState = QurbanSeasonState(
        phase: QurbanSeasonPhase.eid,
        hijriDateString: '1448-12-11',
        dhulHijjahDay: 11,
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            overrides: baseOverrides(
              qurbanState: qurbanState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Qurban'),
          findsOneWidget,
        );

        expect(
          find.text('Eid al-Adha · Day 2'),
          findsOneWidget,
        );
      });
    },
  );

  testWidgets(
    'Home displays district, province, and country for Malazgirt',
    (tester) async {
      const locationState = LocationState(
        status: LocationStatus.success,
        location: PrayerLocation(
          latitude: 39.1466,
          longitude: 42.5438,
          cityName: 'Malazgirt',
          administrativeArea: 'Muş',
          countryName: 'Türkiye',
          timezoneIdentifier: 'Europe/Istanbul',
        ),
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            locale: const Locale('tr'),
            overrides: baseOverrides(
              locationState: locationState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Malazgirt, Muş, Türkiye'),
          findsOneWidget,
        );
      });
    },
  );

  testWidgets(
    'Home never displays raw Current Location or Unknown placeholders',
    (tester) async {
      const placeholderLocationState = LocationState(
        status: LocationStatus.success,
        location: PrayerLocation(
          latitude: 39.1466,
          longitude: 42.5438,
          cityName: 'Current Location',
          countryName: 'Unknown',
          timezoneIdentifier: 'Europe/Istanbul',
        ),
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestableWidget(
            const HomeScreen(),
            locale: const Locale('tr'),
            overrides: baseOverrides(
              locationState: placeholderLocationState,
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.textContaining('Current Location'), findsNothing);
        expect(find.textContaining('Unknown'), findsNothing);
        expect(find.text('39.1466, 42.5438'), findsOneWidget);
      });
    },
  );

  testWidgets(
    'Home displays localized unavailable location fallback in TR, EN, and AR',
    (tester) async {
      const unavailableState = LocationState(
        status: LocationStatus.failure,
        location: null,
      );

      final expectedByLocale = <Locale, String>{
        const Locale('tr'): 'Konum bulunamadı',
        const Locale('en'): 'Location unavailable',
        const Locale('ar'): 'الموقع غير متاح',
      };

      await tester.runAsync(() async {
        for (final entry in expectedByLocale.entries) {
          await tester.pumpWidget(
            buildTestableWidget(
              const HomeScreen(),
              locale: entry.key,
              overrides: baseOverrides(
                locationState: unavailableState,
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.text(entry.value), findsOneWidget);
          expect(find.textContaining('Current Location'), findsNothing);
          expect(find.textContaining('Unknown'), findsNothing);
        }
      });
    },
  );
}
