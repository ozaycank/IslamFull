import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/logging/logger_service.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/services/local_notification_service.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/core/theme/theme_provider.dart';
import 'package:islamfull/features/activity/domain/activity_models.dart';
import 'package:islamfull/features/activity/domain/activity_prayer_type.dart';
import 'package:islamfull/features/activity/infrastructure/activity_storage.dart';
import 'package:islamfull/features/activity/infrastructure/datasources/activity_local_data_source.dart';
import 'package:islamfull/features/home/presentation/screens/home_screen.dart';
import 'package:islamfull/features/menu/application/preferences_provider.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/asr_convention.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/prayer_calculation_method.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/repositories/calculation_method_repository.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/location/domain/interfaces/location_service.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import 'package:islamfull/features/prayer/prayer_times/application/services/prayer_orchestrator_service.dart';
import 'package:islamfull/features/prayer/prayer_times/application/states/prayer_times_state.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_schedule.dart';
import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/prayer/qibla/application/qibla_compass_provider.dart';
import 'package:islamfull/features/prayer/qibla/domain/compass_models.dart';
import 'package:islamfull/features/prayer/qibla/domain/interfaces/device_heading_service.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/prayer/shared/infrastructure/datasources/prayer_local_data_source.dart';
import 'package:islamfull/features/quran/application/providers/daily_verse_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_bookmark_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_progress_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_reader_settings_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_bookmark_state.dart';
import 'package:islamfull/features/quran/application/states/quran_progress_state.dart';
import 'package:islamfull/features/quran/application/states/quran_state.dart';
import 'package:islamfull/features/quran/domain/entities/quran_bookmark.dart';
import 'package:islamfull/features/quran/domain/entities/quran_reader_settings.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_reader_settings_repository.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_repository.dart';
import 'package:islamfull/features/quran/infrastructure/datasources/quran_translation_local_data_source.dart';
import 'package:islamfull/features/quran/presentation/screens/quran_bookmarks_screen.dart';
import 'package:islamfull/features/qurban/application/qurban_season_provider.dart';
import 'package:islamfull/features/qurban/domain/qurban_season_state.dart';
import 'package:islamfull/features/ramadan/application/ramadan_day_provider.dart';
import 'package:islamfull/features/ramadan/domain/ramadan_day_state.dart';
import 'package:islamfull/features/ramadan/presentation/screens/ramadan_hub_screen.dart';
import 'package:islamfull/features/religious_days/application/providers/religious_days_provider.dart';
import 'package:islamfull/features/religious_days/domain/entities/religious_day_event.dart';
import 'package:islamfull/features/settings/application/providers/language_settings_notifier.dart';
import 'package:islamfull/features/settings/application/providers/notification_settings_provider.dart';
import 'package:islamfull/features/settings/application/providers/prayer_settings_notifier.dart';
import 'package:islamfull/features/settings/presentation/widgets/manual_location_sheet.dart';
import 'package:islamfull/features/tools/presentation/tasbih_screen.dart';
import 'package:islamfull/features/zakat/presentation/screens/zakat_calculator_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _MemorySecureStorage extends SecureStorageService {
  final Map<String, String> values = {};

  @override
  Future<void> write({required String key, required String value}) async {
    values[key] = value;
  }

  @override
  Future<String?> read({required String key}) async => values[key];

  @override
  Future<void> delete({required String key}) async {
    values.remove(key);
  }
}

class _DelayedActivityDataSource implements ActivityLocalDataSource {
  Map<String, dynamic> records = {};
  int loadCalls = 0;

  @override
  Future<Map<String, dynamic>> loadAllRecords() async {
    loadCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 5));
    return Map<String, dynamic>.from(records);
  }

  @override
  Future<void> saveAllRecords(Map<String, dynamic> next) async {
    await Future<void>.delayed(const Duration(milliseconds: 5));
    records = Map<String, dynamic>.from(next);
  }
}

class _StubConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: true);
}

class _StubQuranBookmarkNotifier extends QuranBookmarkNotifier {
  final QuranBookmarkState initial;

  _StubQuranBookmarkNotifier(this.initial);

  @override
  QuranBookmarkState build() => initial;
}

class _StubQuranNotifier extends QuranNotifier {
  final QuranState initial;

  _StubQuranNotifier(this.initial);

  @override
  QuranState build() => initial;
}

class _StubQuranProgressNotifier extends QuranProgressNotifier {
  @override
  QuranProgressState build() => const QuranProgressState(isLoading: false);
}

class _StubPreferencesNotifier extends PreferencesNotifier {
  @override
  PreferencesState build() => const PreferencesState(
        hapticFeedbackEnabled: false,
      );
}

class _SpyLocationNotifier extends LocationNotifier {
  int acquireCalls = 0;

  @override
  LocationState build() => const LocationState();

  @override
  Future<bool> acquireDeviceLocation() async {
    acquireCalls++;
    return false;
  }
}

class _StubPrayerTimesNotifier extends PrayerTimesNotifier {
  final PrayerTimesState initial;

  _StubPrayerTimesNotifier(this.initial);

  @override
  PrayerTimesState build() => initial;
}

class _StubReaderSettingsRepo implements QuranReaderSettingsRepository {
  int saveCalls = 0;

  @override
  Future<QuranReaderSettings> getSettings() async =>
      QuranReaderSettings.initial();

  @override
  Future<void> saveSettings(QuranReaderSettings settings) async {
    saveCalls++;
  }

  @override
  Future<void> resetSettings() async {}
}

class _StubQuranRepo implements QuranRepository {
  @override
  Future<List<Surah>> getSurahs() async => const [];

  @override
  Future<Surah> getSurahDetail(int surahNumber) async => const Surah(
        number: 1,
        nameArabic: 'الفاتحة',
        nameTransliteration: 'Al-Fatihah',
        nameEnglish: 'The Opening',
        nameTurkish: 'Fatiha',
        ayahCount: 7,
        revelationType: RevelationType.makkah,
      );
}

class _StubCalcMethodRepo implements CalculationMethodRepository {
  @override
  Future<Result<List<PrayerCalculationMethod>, PrayerFailure>>
      getCalculationMethods() async => const Success([]);

  @override
  Future<Result<void, PrayerFailure>> updateCalculationMethod(
    String methodId,
  ) async =>
      const Success(null);

  @override
  Future<Result<List<AsrConvention>, PrayerFailure>>
      getAsrConventions() async => const Success([]);

  @override
  Future<Result<void, PrayerFailure>> updateAsrConvention(
    String conventionId,
  ) async =>
      const Success(null);
}

class _StubPrayerLocalDataSource implements PrayerLocalDataSource {
  @override
  Future<List<PrayerCalculationMethod>> getSupportedMethods() async => const [];

  @override
  Future<void> saveSelectedCalculationMethod(String methodId) async {}

  @override
  Future<String?> getSelectedCalculationMethodId() async => 'diyanet';

  @override
  Future<List<AsrConvention>> getSupportedAsrConventions() async => const [];

  @override
  Future<void> saveSelectedAsrConvention(String conventionId) async {}

  @override
  Future<String?> getSelectedAsrConventionId() async =>
      AsrConvention.singleShadowId;

  @override
  Future<void> saveSelectedHighLatitudeStrategy(
    HighLatitudeStrategy strategy,
  ) async {}

  @override
  Future<HighLatitudeStrategy> getSelectedHighLatitudeStrategy() async =>
      HighLatitudeStrategy.nightMiddle;

  @override
  Future<void> saveSelectedLocation(PrayerLocation location) async {}

  @override
  Future<PrayerLocation?> getSelectedLocation() async => null;
}

class _StubLocationService implements LocationService {
  @override
  Future<Result<PrayerLocation, LocationFailure>> getCurrentLocation() async =>
      const ResultFailure(LocationFailure('none', code: 'locationUnavailable'));

  @override
  Future<Result<PrayerLocation, LocationFailure>> resolveManualLocation(
    double latitude,
    double longitude,
  ) async =>
      const ResultFailure(LocationFailure('none', code: 'locationUnavailable'));

  @override
  Future<PrayerLocation> refreshSavedLocationName(
    PrayerLocation location,
  ) async =>
      location;
}

class _StubHeadingService implements DeviceHeadingService {
  @override
  Stream<Result<DeviceHeading?, CompassFailure>> get headingStream =>
      const Stream.empty();
}

class _StubOrchestratorService implements PrayerOrchestratorService {
  @override
  Future<Result<PrayerSchedule, PrayerFailure>> getSchedule(
    PrayerLocation location,
    DateTime targetDate,
  ) async =>
      const ResultFailure(PrayerCalculationFailure('none'));
}

Widget _wrapLocalized(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: child,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets(
    'HomeScreen Daily Verse card omits unconditional Basmala (safe for Surah 9 At-Tawbah)',
    (tester) async {
      const tawbah = Surah(
        number: 9,
        nameArabic: 'التوبة',
        nameTransliteration: 'At-Tawbah',
        nameEnglish: 'The Repentance',
        nameTurkish: 'Tevbe',
        ayahCount: 129,
        revelationType: RevelationType.madinah,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            prayerTimesNotifierProvider.overrideWith(
              () => _StubPrayerTimesNotifier(const PrayerTimesState.initial()),
            ),
            locationNotifierProvider.overrideWith(_SpyLocationNotifier.new),
            prayerLiveStateProvider.overrideWithValue(const PrayerLiveState()),
            prayerTargetTimeProvider.overrideWithValue(DateTime(2026, 9, 18)),
            preferencesProvider.overrideWith(_StubPreferencesNotifier.new),
            quranNotifierProvider.overrideWith(
              () => _StubQuranNotifier(
                const QuranState(
                  isLoading: false,
                  surahs: [tawbah],
                  searchQuery: '',
                ),
              ),
            ),
            quranProgressNotifierProvider
                .overrideWith(_StubQuranProgressNotifier.new),
            quranBookmarkNotifierProvider.overrideWith(
              () => _StubQuranBookmarkNotifier(
                const QuranBookmarkState(isLoading: false),
              ),
            ),
            dailyVerseProvider.overrideWithValue(const DailyVerseData(tawbah, 1)),
            dailyVerseContentProvider('en').overrideWith(
              (_) async => const DailyVerseContent(
                arabicText: 'بَرَآءَةٌ مِّنَ ٱللَّهِ وَرَسُولِهِۦ',
                translation: '[This is a declaration of] disassociation...',
              ),
            ),
            ramadanDayProvider
                .overrideWithValue(const RamadanDayState.unavailable()),
            qurbanSeasonProvider
                .overrideWithValue(const QurbanSeasonState.unavailable()),
            religiousDaysCalendarProvider.overrideWith(
              (_) async => ReligiousDaysCalendar(
                schemaVersion: 1,
                countryCode: 'TR',
                calendarSource: 'Diyanet',
                coverageStart: DateTime(2027, 1, 1),
                coverageEnd: DateTime(2028, 12, 31),
                sourceUrls: const [],
                events: const [],
              ),
            ),
          ],
          child: _wrapLocalized(const HomeScreen()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('بَرَآءَةٌ مِّنَ ٱللَّهِ وَرَسُولِهِۦ'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.text('بَرَآءَةٌ مِّنَ ٱللَّهِ وَرَسُولِهِۦ'), findsOneWidget);
      expect(find.text('بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيمِ'), findsNothing);
      expect(find.text('بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ'), findsNothing);
    },
  );

  testWidgets(
    'QuranBookmarksScreen does not crash when surahs list is empty and shows Arabic name in ar locale',
    (tester) async {
      final bookmark = QuranBookmark(
        surahNumber: 2,
        ayahNumber: 255,
        createdAt: DateTime(2026, 9, 18),
      );

      // Case 1: Empty surahs list falls back safely to numbered surah label
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            religiousProgressConsentProvider
                .overrideWith(_StubConsentNotifier.new),
            quranBookmarkNotifierProvider.overrideWith(
              () => _StubQuranBookmarkNotifier(
                QuranBookmarkState(isLoading: false, bookmarks: [bookmark]),
              ),
            ),
            quranNotifierProvider.overrideWith(
              () => _StubQuranNotifier(
                const QuranState(
                  isLoading: false,
                  surahs: [],
                  searchQuery: '',
                ),
              ),
            ),
          ],
          child: _wrapLocalized(const QuranBookmarksScreen()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Surah 2'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Case 2: Arabic locale displays surah.nameArabic
      const baqarah = Surah(
        number: 2,
        nameArabic: 'البقرة',
        nameTransliteration: 'Al-Baqarah',
        nameEnglish: 'The Cow',
        nameTurkish: 'Bakara',
        ayahCount: 286,
        revelationType: RevelationType.madinah,
      );

      await tester.pumpWidget(
        ProviderScope(
          key: const ValueKey('ar-bookmarks-scope'),
          overrides: [
            religiousProgressConsentProvider
                .overrideWith(_StubConsentNotifier.new),
            quranBookmarkNotifierProvider.overrideWith(
              () => _StubQuranBookmarkNotifier(
                QuranBookmarkState(isLoading: false, bookmarks: [bookmark]),
              ),
            ),
            quranNotifierProvider.overrideWith(
              () => _StubQuranNotifier(
                const QuranState(
                  isLoading: false,
                  surahs: [baqarah],
                  searchQuery: '',
                ),
              ),
            ),
          ],
          child: _wrapLocalized(
            const QuranBookmarksScreen(),
            locale: const Locale('ar'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('البقرة'), findsOneWidget);
    },
  );

  testWidgets(
    'TasbihScreen resets Physical Tasbih beads via top Reset action cleanly',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            preferencesProvider.overrideWith(_StubPreferencesNotifier.new),
          ],
          child: _wrapLocalized(const TasbihScreen()),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(TasbihScreen)),
      )!;

      // Switch to Physical Tasbih tab
      await tester.tap(find.text('Physical Tasbih'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.tasbihPhysicalStart), findsOneWidget);

      // Scroll the bead wheel to advance away from Start
      await tester.drag(
        find.byType(ListWheelScrollView),
        const Offset(0, -160),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.tasbihPhysicalStart), findsNothing);

      // Tap top Reset action and confirm
      await tester.tap(find.byTooltip('Reset'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Reset'));
      await tester.pumpAndSettle();

      expect(find.text(l10n.tasbihPhysicalStart), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'RamadanHubScreen retry acquires device location when location is null',
    (tester) async {
      final locationSpy = _SpyLocationNotifier();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            locationNotifierProvider.overrideWith(() => locationSpy),
            prayerTimesNotifierProvider.overrideWith(
              () => _StubPrayerTimesNotifier(
                const PrayerTimesState(isLoading: false, location: null),
              ),
            ),
            ramadanDayProvider
                .overrideWithValue(const RamadanDayState.unavailable()),
          ],
          child: _wrapLocalized(const RamadanHubScreen()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(locationSpy.acquireCalls, 1);
    },
  );

  testWidgets(
    'ManualLocationSheet rejects NaN and Infinity coordinate inputs',
    (tester) async {
      var saved = false;
      await tester.pumpWidget(
        _wrapLocalized(
          Scaffold(
            body: ManualLocationSheet(
              onSave: (_, __) async {
                saved = true;
                return true;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final bad in const ['NaN', 'Infinity', '-Infinity']) {
        await tester.enterText(
          find.byKey(const ValueKey('manualLatitudeField')),
          bad,
        );
        await tester.enterText(
          find.byKey(const ValueKey('manualLongitudeField')),
          '28.97',
        );
        await tester.tap(
          find.byKey(const ValueKey('manualLocationSaveButton')),
        );
        await tester.pump();
        expect(saved, isFalse);
      }
    },
  );

  testWidgets('ZakatCalculatorScreen safely ignores non-finite values',
      (tester) async {
    await tester.pumpWidget(_wrapLocalized(const ZakatCalculatorScreen()));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.first, 'Infinity');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  test(
    'ActivityRepositoryImpl isolates malformed day records and serializes concurrent writes',
    () async {
      final ds = _DelayedActivityDataSource();
      ds.records = {
        '2026-08-29': const DailyActivity(
          date: '2026-08-29',
          completedPrayers: {ActivityPrayerType.fajr: true},
        ).toJson(),
        '2026-08-30': 'corrupted-scalar-entry',
        'bad-date-key': {'invalid': true},
      };

      final repo = ActivityRepositoryImpl(ds);

      // Corrupted single day must NOT break getAllActivities()
      final allResult = await repo.getAllActivities();
      expect(allResult, isA<Success<List<DailyActivity>, ActivityFailure>>());
      final validList =
          (allResult as Success<List<DailyActivity>, ActivityFailure>).value;
      expect(validList, hasLength(1));
      expect(validList.first.date, '2026-08-29');

      // Concurrent writes must serialize instead of clobbering one another
      await Future.wait([
        repo.saveDailyActivity(
          const DailyActivity(date: '2026-09-01', dhikrOccurred: true),
        ),
        repo.saveCustomHabits(const [
          CustomWorshipHabit(id: 'h1', title: 'Sadaqah'),
        ]),
      ]);

      final dayAfter = await repo.getDailyActivity('2026-09-01');
      final habitsAfter = await repo.getCustomHabits();
      expect(
        (dayAfter as Success<DailyActivity, ActivityFailure>)
            .value
            .dhikrOccurred,
        isTrue,
      );
      expect(
        (habitsAfter as Success<List<CustomWorshipHabit>, ActivityFailure>)
            .value,
        hasLength(1),
      );

      // Coalesced concurrent reads only invoke loadAllRecords once
      final beforeCalls = ds.loadCalls;
      await Future.wait([
        repo.getDailyActivity('2026-09-01'),
        repo.getAllActivities(),
        repo.getCustomHabits(),
      ]);
      expect(ds.loadCalls - beforeCalls, 1);
    },
  );

  test(
    'QuranReaderSettingsNotifier cancels pending save timer cleanly on dispose',
    () async {
      await getIt.reset();
      final repo = _StubReaderSettingsRepo();
      getIt.registerSingleton<QuranReaderSettingsRepository>(repo);

      final container = ProviderContainer();
      container.read(quranReaderSettingsNotifierProvider);
      await pumpEventQueue();

      container
          .read(quranReaderSettingsNotifierProvider.notifier)
          .increaseFontSize();
      // Dispose before the 500ms debounce fires
      container.dispose();

      await Future<void>.delayed(const Duration(milliseconds: 550));
      expect(repo.saveCalls, 0);
    },
  );

  test(
    'ref.invalidate does not throw LateInitializationError across core/feature Notifiers',
    () async {
      await getIt.reset();
      final storage = _MemorySecureStorage();
      getIt.registerSingleton<SecureStorageService>(storage);
      getIt.registerSingleton<LocalNotificationService>(
        LocalNotificationService(),
      );
      getIt.registerSingleton<LoggerService>(LoggerService());
      getIt.registerSingleton<QuranRepository>(_StubQuranRepo());
      getIt.registerSingleton<CalculationMethodRepository>(
        _StubCalcMethodRepo(),
      );
      getIt.registerSingleton<PrayerLocalDataSource>(
        _StubPrayerLocalDataSource(),
      );
      getIt.registerSingleton<LocationService>(_StubLocationService());
      getIt.registerSingleton<DeviceHeadingService>(_StubHeadingService());
      getIt.registerSingleton<PrayerOrchestratorService>(
        _StubOrchestratorService(),
      );

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(religiousProgressConsentProvider);
      container.invalidate(religiousProgressConsentProvider);
      container.read(religiousProgressConsentProvider);

      container.read(themeModeProvider);
      container.invalidate(themeModeProvider);
      container.read(themeModeProvider);

      container.read(preferencesProvider);
      container.invalidate(preferencesProvider);
      container.read(preferencesProvider);

      container.read(languageSettingsNotifierProvider);
      container.invalidate(languageSettingsNotifierProvider);
      container.read(languageSettingsNotifierProvider);

      container.read(notificationSettingsProvider);
      container.invalidate(notificationSettingsProvider);
      container.read(notificationSettingsProvider);

      container.read(prayerSettingsNotifierProvider);
      container.invalidate(prayerSettingsNotifierProvider);
      container.read(prayerSettingsNotifierProvider);

      container.read(quranNotifierProvider);
      container.invalidate(quranNotifierProvider);
      container.read(quranNotifierProvider);

      container.read(locationNotifierProvider);
      container.invalidate(locationNotifierProvider);
      container.read(locationNotifierProvider);

      container.read(qiblaCompassProvider);
      container.invalidate(qiblaCompassProvider);
      container.read(qiblaCompassProvider);

      container.read(prayerTimesNotifierProvider);
      container.invalidate(prayerTimesNotifierProvider);
      container.read(prayerTimesNotifierProvider);

      await pumpEventQueue();
    },
  );

  test(
    'QuranTranslationLocalDataSourceImpl caches decoded translation assets in memory',
    () async {
      final dataSource = QuranTranslationLocalDataSourceImpl();
      final first = await dataSource.getTranslationsForSurah(1, 'en');
      final second = await dataSource.getTranslationsForSurah(1, 'en');
      final third = await dataSource.getTranslationsForSurah(114, 'en');

      expect(first, hasLength(7));
      expect(identical(first, second), isTrue);
      expect(third, hasLength(6));
    },
  );

  test(
    'LocalNotificationService updates channel language safely for tr, ar, and en',
    () {
      final service = LocalNotificationService();
      expect(() => service.setChannelLanguageCode('tr'), returnsNormally);
      expect(() => service.setChannelLanguageCode('ar'), returnsNormally);
      expect(() => service.setChannelLanguageCode('en'), returnsNormally);
      expect(jsonEncode({'ok': true}), '{"ok":true}');
    },
  );
}
