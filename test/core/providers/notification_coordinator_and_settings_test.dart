import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/providers/notification_coordinator_provider.dart';
import 'package:islamfull/core/services/local_notification_service.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import 'package:islamfull/features/prayer/prayer_times/application/states/prayer_times_state.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_day.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_schedule.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/entities/prayer_time.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/repositories/prayer_times_repository.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/value_objects/prayer_name.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/quran/domain/entities/ayah.dart';
import 'package:islamfull/features/quran/domain/entities/quran_translation.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_repository.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_translation_repository.dart';
import 'package:islamfull/features/settings/application/providers/language_settings_notifier.dart';
import 'package:islamfull/features/settings/application/providers/notification_settings_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(tz_data.initializeTimeZones);

  const istanbul = PrayerLocation(
    latitude: 41.0082,
    longitude: 28.9784,
    cityName: 'Istanbul',
    countryName: 'Türkiye',
    timezoneIdentifier: 'Europe/Istanbul',
  );

  late _InMemorySecureStorage storage;
  late _RecordingLocalNotificationService notificationService;
  late _FakePrayerTimesRepository prayerRepo;
  late _FakeQuranRepository quranRepo;
  late _FakeQuranTranslationRepository translationRepo;

  setUp(() async {
    await getIt.reset();

    storage = _InMemorySecureStorage();
    notificationService = _RecordingLocalNotificationService();
    prayerRepo = _FakePrayerTimesRepository();
    quranRepo = _FakeQuranRepository();
    translationRepo = _FakeQuranTranslationRepository();

    getIt.registerSingleton<SecureStorageService>(storage);
    getIt.registerSingleton<LocalNotificationService>(notificationService);
    getIt.registerSingleton<PrayerTimesRepository>(prayerRepo);
    getIt.registerSingleton<QuranRepository>(quranRepo);
    getIt.registerSingleton<QuranTranslationRepository>(translationRepo);
  });

  tearDown(() async {
    await getIt.reset();
  });

  PrayerSchedule scheduleForDate(DateTime date) {
    return PrayerSchedule(
      yesterday: PrayerDay(
        targetDate: date.subtract(const Duration(days: 1)),
        prayerTimes: const [],
      ),
      today: PrayerDay(
        targetDate: date,
        prayerTimes: const [],
      ),
      tomorrow: PrayerDay(
        targetDate: date.add(const Duration(days: 1)),
        prayerTimes: const [],
      ),
    );
  }

  Future<void> flushAsync() async {
    for (var i = 0; i < 6; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  test(
    'denying permission keeps masterEnabled false and cancels all notifications',
    () async {
      notificationService.grantPermission = false;

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _StubLanguageNotifier(const Locale('tr')),
          ),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                location: istanbul,
                schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      notificationService.resetCounters();

      final result = await container
          .read(notificationSettingsProvider.notifier)
          .toggleMaster(true);

      expect(result, isFalse);
      expect(container.read(notificationSettingsProvider).masterEnabled, isFalse);
      expect(notificationService.cancelAllCount, greaterThanOrEqualTo(1));
      expect(notificationService.scheduledPrayerCalls, isEmpty);
      expect(notificationService.scheduledExactPrayerCalls, isEmpty);
    },
  );

  test(
    'disabling master cancels all pending notifications and disabling daily verse cancels only daily verse',
    () async {
      await storage.setNotificationsEnabled(true);
      await storage.setDailyVerseEnabled(true);

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _StubLanguageNotifier(const Locale('en')),
          ),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                location: istanbul,
                schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      expect(notificationService.scheduledPrayerCalls, isNotEmpty);
      expect(notificationService.scheduledDailyVerseCalls, isNotEmpty);

      // Disabling daily verse only cancels daily verse, not prayer schedules.
      notificationService.resetCounters();
      await container
          .read(notificationSettingsProvider.notifier)
          .toggleDailyVerse(false);
      await flushAsync();

      expect(notificationService.cancelDailyVerseWindowCount, 1);
      expect(notificationService.cancelAllCount, 0);
      expect(notificationService.scheduledDailyVerseCalls, isEmpty);

      // Disabling master cancels everything.
      notificationService.resetCounters();
      await container
          .read(notificationSettingsProvider.notifier)
          .toggleMaster(false);
      await flushAsync();

      expect(notificationService.cancelAllCount, greaterThanOrEqualTo(1));
      expect(notificationService.scheduledPrayerCalls, isEmpty);
      expect(notificationService.scheduledExactPrayerCalls, isEmpty);
    },
  );

  test(
    'calendar day change rolls forward both prayer and daily verse schedules',
    () async {
      await storage.setNotificationsEnabled(true);
      await storage.setDailyVerseEnabled(true);

      final prayerNotifier = _StubPrayerTimesNotifier(
        PrayerTimesState(
          location: istanbul,
          schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
        ),
      );

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _StubLanguageNotifier(const Locale('tr')),
          ),
          prayerTimesNotifierProvider.overrideWith(() => prayerNotifier),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      notificationService.resetCounters();

      // Simulate midnight / resume refresh on the next calendar day with the
      // same location.
      prayerNotifier.emit(
        PrayerTimesState(
          location: istanbul,
          schedule: scheduleForDate(DateTime.utc(2026, 9, 19)),
        ),
      );
      await flushAsync();

      expect(notificationService.cancelPrayerWindowCount, 1);
      expect(notificationService.scheduledPrayerCalls, isNotEmpty);
      expect(notificationService.cancelDailyVerseWindowCount, 1);
      expect(notificationService.scheduledDailyVerseCalls, isNotEmpty);
    },
  );

  test(
    'changing application language reschedules both prayer and daily verse notifications in the new locale',
    () async {
      await storage.setNotificationsEnabled(true);
      await storage.setDailyVerseEnabled(true);

      final languageNotifier = _StubLanguageNotifier(const Locale('en'));

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(() => languageNotifier),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                location: istanbul,
                schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      expect(
        notificationService.scheduledDailyVerseCalls.first.title,
        'Verse of the Day',
      );

      notificationService.resetCounters();

      languageNotifier.emit(const Locale('tr'));
      await flushAsync();

      expect(
        notificationService.scheduledPrayerCalls.first.title,
        'Namaz Hatırlatıcı',
      );
      expect(
        notificationService.scheduledDailyVerseCalls.first.title,
        'Günün Ayeti',
      );
    },
  );

  test(
    'activity reminder is disabled by default and schedules/cancels cleanly when toggled with consent',
    () async {
      await storage.setReligiousProgressConsent(true);
      await storage.setNotificationsEnabled(true);

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _StubLanguageNotifier(const Locale('tr')),
          ),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                location: istanbul,
                schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      expect(
        container.read(notificationSettingsProvider).activityReminderEnabled,
        isFalse,
      );
      expect(notificationService.scheduledActivityReminderCalls, isEmpty);

      notificationService.resetCounters();
      await container
          .read(notificationSettingsProvider.notifier)
          .toggleActivityReminder(true);
      await flushAsync();

      expect(notificationService.scheduledActivityReminderCalls, isNotEmpty);
      expect(
        notificationService.scheduledActivityReminderCalls.first.title,
        'Günlük İbadet Kaydı',
      );

      // Disabling cancels only activity reminders without touching prayers
      notificationService.resetCounters();
      await container
          .read(notificationSettingsProvider.notifier)
          .toggleActivityReminder(false);
      await flushAsync();

      expect(notificationService.cancelActivityReminderWindowCount, 1);
      expect(notificationService.cancelAllCount, 0);
      expect(notificationService.scheduledActivityReminderCalls, isEmpty);
    },
  );

  test(
    'activity reminder is blocked without consent and cancelled when consent is withdrawn',
    () async {
      await storage.setReligiousProgressConsent(true);
      await storage.setNotificationsEnabled(true);
      await storage.setActivityReminderEnabled(true);

      final container = ProviderContainer(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _StubLanguageNotifier(const Locale('tr')),
          ),
          prayerTimesNotifierProvider.overrideWith(
            () => _StubPrayerTimesNotifier(
              PrayerTimesState(
                location: istanbul,
                schedule: scheduleForDate(DateTime.utc(2026, 9, 18)),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(notificationCoordinatorProvider);
      await flushAsync();

      expect(notificationService.scheduledActivityReminderCalls, isNotEmpty);

      notificationService.resetCounters();
      await container
          .read(religiousProgressConsentProvider.notifier)
          .withdrawAndDelete();
      await flushAsync();

      expect(
        container.read(notificationSettingsProvider).activityReminderEnabled,
        isFalse,
      );
      expect(
        notificationService.cancelActivityReminderWindowCount,
        greaterThanOrEqualTo(1),
      );
      expect(notificationService.scheduledActivityReminderCalls, isEmpty);
    },
  );
}

class _InMemorySecureStorage extends SecureStorageService {
  final Map<String, String> _values = {};

  @override
  Future<void> write({required String key, required String value}) async {
    _values[key] = value;
  }

  @override
  Future<String?> read({required String key}) async => _values[key];

  @override
  Future<void> delete({required String key}) async {
    _values.remove(key);
  }
}

class _StubLanguageNotifier extends LanguageSettingsNotifier {
  final Locale initialLocale;

  _StubLanguageNotifier(this.initialLocale);

  @override
  LanguageState build() => LanguageState(initialLocale);

  void emit(Locale locale) {
    state = LanguageState(locale);
  }
}

class _StubPrayerTimesNotifier extends PrayerTimesNotifier {
  final PrayerTimesState initialState;

  _StubPrayerTimesNotifier(this.initialState);

  @override
  PrayerTimesState build() => initialState;

  void emit(PrayerTimesState next) {
    state = next;
  }
}

class _RecordingLocalNotificationService extends LocalNotificationService {
  bool grantPermission = true;
  int cancelAllCount = 0;
  int cancelPrayerWindowCount = 0;
  int cancelDailyVerseWindowCount = 0;
  int cancelActivityReminderWindowCount = 0;
  final List<({String title, String body})> scheduledPrayerCalls = [];
  final List<({String title, String body})> scheduledExactPrayerCalls = [];
  final List<({String title, String body, String payload})>
      scheduledDailyVerseCalls = [];
  final List<({String title, String body})> scheduledActivityReminderCalls = [];

  @override
  bool get isSupportedPlatform => true;

  @override
  Future<bool> requestPermission() async => grantPermission;

  @override
  Future<void> cancelAll() async {
    cancelAllCount++;
  }

  @override
  Future<void> cancelLegacyDailyVerseSchedules() async {}

  @override
  Future<void> cancelDailyVerseWindow(
    DateTime startDate, {
    required int days,
  }) async {
    cancelDailyVerseWindowCount++;
  }

  @override
  Future<void> cancelActivityReminderWindow(
    DateTime startDate, {
    required int days,
  }) async {
    cancelActivityReminderWindowCount++;
  }

  @override
  Future<void> cancelPrayerNotificationsWindow(
    DateTime startDate, {
    required int days,
  }) async {
    cancelPrayerWindowCount++;
  }

  @override
  Future<void> schedulePrayer(
    PrayerTime prayer,
    int reminderMinutes,
    String title,
    String body,
    String timezoneId,
  ) async {
    scheduledPrayerCalls.add((title: title, body: body));
  }

  @override
  Future<void> schedulePrayerAtTime(
    PrayerTime prayer,
    String title,
    String body,
    String timezoneId,
  ) async {
    scheduledExactPrayerCalls.add((title: title, body: body));
  }

  @override
  Future<bool> scheduleDailyVerseForDate({
    required DateTime date,
    required String timeString,
    required String title,
    required String body,
    required String timezoneId,
    required String payload,
  }) async {
    scheduledDailyVerseCalls.add((title: title, body: body, payload: payload));
    return true;
  }

  @override
  Future<bool> scheduleActivityReminderForDate({
    required DateTime date,
    required String timeString,
    required String title,
    required String body,
    required String timezoneId,
  }) async {
    scheduledActivityReminderCalls.add((title: title, body: body));
    return true;
  }

  void resetCounters() {
    cancelAllCount = 0;
    cancelPrayerWindowCount = 0;
    cancelDailyVerseWindowCount = 0;
    cancelActivityReminderWindowCount = 0;
    scheduledPrayerCalls.clear();
    scheduledExactPrayerCalls.clear();
    scheduledDailyVerseCalls.clear();
    scheduledActivityReminderCalls.clear();
  }
}

class _FakePrayerTimesRepository implements PrayerTimesRepository {
  @override
  Future<Result<PrayerDay, PrayerFailure>> getPrayerTimes(
    PrayerLocation location,
    DateTime targetDate,
  ) async {
    final timezone = tz.getLocation(location.timezoneIdentifier);
    final prayers = <(PrayerName, int)>[
      (PrayerName.fajr, 5),
      (PrayerName.sunrise, 6),
      (PrayerName.dhuhr, 12),
      (PrayerName.asr, 15),
      (PrayerName.maghrib, 18),
      (PrayerName.isha, 20),
    ];

    return Success(
      PrayerDay(
        targetDate: targetDate,
        prayerTimes: [
          for (final entry in prayers)
            PrayerTime(
              name: entry.$1,
              time: tz.TZDateTime(
                timezone,
                targetDate.year,
                targetDate.month,
                targetDate.day,
                entry.$2,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Future<Result<PrayerDay, PrayerFailure>> refreshPrayerTimes(
    PrayerLocation location,
    DateTime targetDate,
  ) =>
      getPrayerTimes(location, targetDate);
}

class _FakeQuranRepository implements QuranRepository {
  static const _surah = Surah(
    number: 1,
    nameArabic: 'الفاتحة',
    nameTransliteration: 'Al-Fatihah',
    nameEnglish: 'The Opening',
    nameTurkish: 'Fatiha',
    ayahCount: 2,
    revelationType: RevelationType.makkah,
    ayahs: [
      Ayah(
        number: 1,
        numberInSurah: 1,
        text: 'ARABIC 1',
        page: 1,
        hizbQuarter: 1,
        juz: 1,
      ),
      Ayah(
        number: 2,
        numberInSurah: 2,
        text: 'ARABIC 2',
        page: 1,
        hizbQuarter: 1,
        juz: 1,
      ),
    ],
  );

  @override
  Future<List<Surah>> getSurahs() async => const [_surah];

  @override
  Future<Surah> getSurahDetail(int surahNumber) async => _surah;
}

class _FakeQuranTranslationRepository implements QuranTranslationRepository {
  @override
  Future<List<QuranTranslation>> getTranslationsForSurah(
    int surahNumber,
    String languageCode,
  ) async {
    return [
      QuranTranslation(
        surahNumber: surahNumber,
        ayahNumber: 1,
        text: '$languageCode 1',
        languageCode: languageCode,
      ),
      QuranTranslation(
        surahNumber: surahNumber,
        ayahNumber: 2,
        text: '$languageCode 2',
        languageCode: languageCode,
      ),
    ];
  }
}
