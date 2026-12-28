import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/activity/domain/activity_models.dart';
import 'package:islamfull/features/activity/domain/activity_prayer_type.dart';
import 'package:islamfull/features/activity/infrastructure/activity_storage.dart';
import 'package:islamfull/features/activity/infrastructure/datasources/activity_local_data_source.dart';

class _InMemorySecureStorageService extends SecureStorageService {
  final Map<String, String> store = {};

  @override
  Future<void> write({required String key, required String value}) async {
    store[key] = value;
  }

  @override
  Future<String?> read({required String key}) async => store[key];

  @override
  Future<void> delete({required String key}) async {
    store.remove(key);
  }
}

void main() {
  late _InMemorySecureStorageService storage;
  late ActivityLocalDataSource dataSource;
  late ActivityRepositoryImpl repository;

  setUp(() async {
    storage = _InMemorySecureStorageService();
    await storage.setReligiousProgressConsent(true);
    dataSource = ActivityLocalDataSourceImpl(storage);
    repository = ActivityRepositoryImpl(dataSource);
  });

  test('persists extended worship records and custom habits across restarts',
      () async {
    const habit = CustomWorshipHabit(
      id: 'h_duha',
      title: 'Duha Prayer',
      icon: ActivityHabitIcon.sun,
    );

    final habitSave = await repository.saveCustomHabits([habit]);
    expect(habitSave, isA<Success<void, ActivityFailure>>());

    const record = DailyActivity(
      date: '2026-08-29',
      completedPrayers: {
        ActivityPrayerType.fajr: true,
        ActivityPrayerType.dhuhr: true,
        ActivityPrayerType.asr: false,
        ActivityPrayerType.maghrib: false,
        ActivityPrayerType.isha: false,
      },
      quranReadingOccurred: true,
      dhikrOccurred: true,
      fastingOccurred: true,
      completedCustomHabits: {'h_duha': true},
      note: 'Peaceful day',
    );

    final saveResult = await repository.saveDailyActivity(record);
    expect(saveResult, isA<Success<void, ActivityFailure>>());

    // Simulate app restart with fresh data source & repository over same storage.
    final restartedRepo = ActivityRepositoryImpl(
      ActivityLocalDataSourceImpl(storage),
    );

    final loadedDay = await restartedRepo.getDailyActivity('2026-08-29');
    expect(loadedDay, isA<Success<DailyActivity, ActivityFailure>>());
    final activity = (loadedDay as Success<DailyActivity, ActivityFailure>).value;
    expect(activity.completedPrayerCount, 2);
    expect(activity.quranReadingOccurred, isTrue);
    expect(activity.dhikrOccurred, isTrue);
    expect(activity.fastingOccurred, isTrue);
    expect(activity.completedCustomHabits['h_duha'], isTrue);
    expect(activity.note, 'Peaceful day');

    final loadedHabits = await restartedRepo.getCustomHabits();
    expect(loadedHabits, isA<Success<List<CustomWorshipHabit>, ActivityFailure>>());
    expect(
      (loadedHabits as Success<List<CustomWorshipHabit>, ActivityFailure>).value,
      [habit],
    );

    // _custom_habits metadata key must never leak into getAllActivities()
    final allResult = await restartedRepo.getAllActivities();
    final all = (allResult as Success<List<DailyActivity>, ActivityFailure>).value;
    expect(all, hasLength(1));
    expect(all.first.date, '2026-08-29');
  });

  test('loads legacy v2 records cleanly without data loss', () async {
    storage.store[SecureStorageService.keyActivityRecords] = jsonEncode({
      '2026-08-10': {
        'date': '2026-08-10',
        'prayers': {
          'fajr': true,
          'dhuhr': true,
          'asr': true,
          'maghrib': false,
          'isha': false,
        },
        'quran': true,
      },
    });

    final result = await repository.getDailyActivity('2026-08-10');
    final activity = (result as Success<DailyActivity, ActivityFailure>).value;
    expect(activity.completedPrayerCount, 3);
    expect(activity.quranReadingOccurred, isTrue);
    expect(activity.dhikrOccurred, isFalse);
    expect(activity.fastingOccurred, isFalse);
    expect(activity.note, '');
  });

  test('prunes empty days on save and deletes records cleanly', () async {
    const activeDay = DailyActivity(
      date: '2026-08-28',
      completedPrayers: {ActivityPrayerType.fajr: true},
    );
    await repository.saveDailyActivity(activeDay);

    // Saving an empty version removes the date key from storage
    await repository.saveDailyActivity(const DailyActivity(date: '2026-08-28'));

    final allAfterPrune = await repository.getAllActivities();
    expect(
      (allAfterPrune as Success<List<DailyActivity>, ActivityFailure>).value,
      isEmpty,
    );

    await repository.saveDailyActivity(activeDay);
    await repository.deleteDailyActivity('2026-08-28');
    final allAfterDelete = await repository.getAllActivities();
    expect(
      (allAfterDelete as Success<List<DailyActivity>, ActivityFailure>).value,
      isEmpty,
    );
  });

  test('withdrawing consent clears both worship records and custom habits',
      () async {
    await repository.saveCustomHabits(const [
      CustomWorshipHabit(id: 'h1', title: 'Charity'),
    ]);
    await repository.saveDailyActivity(
      const DailyActivity(date: '2026-08-28', dhikrOccurred: true),
    );

    await storage.setReligiousProgressConsent(false);
    await storage.clearReligiousProgressData();

    expect(storage.store[SecureStorageService.keyActivityRecords], isNull);

    // Re-granting consent starts cleanly empty
    await storage.setReligiousProgressConsent(true);
    final all = await repository.getAllActivities();
    final habits = await repository.getCustomHabits();
    expect((all as Success<List<DailyActivity>, ActivityFailure>).value, isEmpty);
    expect(
      (habits as Success<List<CustomWorshipHabit>, ActivityFailure>).value,
      isEmpty,
    );
  });
}
