import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/features/activity/application/activity_provider.dart';
import 'package:islamfull/features/activity/domain/activity_models.dart';
import 'package:islamfull/features/activity/domain/activity_prayer_type.dart';
import 'package:islamfull/features/activity/utils/activity_date_utils.dart';

class FakeActivityRepository implements ActivityRepository {
  late Result<DailyActivity, ActivityFailure> dailyResult;

  final Map<String, DailyActivity> recordsByDate = {};

  Result<List<DailyActivity>, ActivityFailure> historyResult =
      const Success([]);

  Result<void, ActivityFailure> saveResult = const Success(null);
  Result<void, ActivityFailure> deleteResult = const Success(null);
  Result<List<CustomWorshipHabit>, ActivityFailure> habitsResult =
      const Success([]);
  Result<void, ActivityFailure> saveHabitsResult = const Success(null);

  Completer<Result<void, ActivityFailure>>? pendingSave;

  int saveCalls = 0;
  int deleteCalls = 0;
  DailyActivity? lastSavedActivity;
  List<CustomWorshipHabit> storedHabits = const [];

  @override
  Future<Result<DailyActivity, ActivityFailure>> getDailyActivity(
    String date,
  ) async {
    if (recordsByDate.containsKey(date)) {
      return Success(recordsByDate[date]!);
    }
    return dailyResult;
  }

  @override
  Future<Result<List<DailyActivity>, ActivityFailure>>
      getAllActivities() async {
    return historyResult;
  }

  @override
  Future<Result<void, ActivityFailure>> saveDailyActivity(
    DailyActivity activity,
  ) {
    saveCalls++;
    lastSavedActivity = activity;

    final pending = pendingSave;

    if (pending != null) {
      return pending.future;
    }

    if (saveResult is Success<void, ActivityFailure>) {
      if (activity.hasAnyRecordedActivity) {
        recordsByDate[activity.date] = activity;
      } else {
        recordsByDate.remove(activity.date);
      }
    }

    return Future.value(
      saveResult,
    );
  }

  @override
  Future<Result<void, ActivityFailure>> deleteDailyActivity(
    String date,
  ) async {
    deleteCalls++;
    if (deleteResult is Success<void, ActivityFailure>) {
      recordsByDate.remove(date);
    }
    return deleteResult;
  }

  @override
  Future<Result<List<CustomWorshipHabit>, ActivityFailure>>
      getCustomHabits() async {
    return habitsResult;
  }

  @override
  Future<Result<void, ActivityFailure>> saveCustomHabits(
    List<CustomWorshipHabit> habits,
  ) async {
    if (saveHabitsResult is Success<void, ActivityFailure>) {
      storedHabits = List.unmodifiable(habits);
      habitsResult = Success(storedHabits);
    }
    return saveHabitsResult;
  }
}

void main() {
  late FakeActivityRepository repository;

  late String today;

  setUp(() {
    today = ActivityDateUtils.today();

    repository = FakeActivityRepository();

    repository.dailyResult = Success(
      DailyActivity(
        date: today,
      ),
    );
  });

  test(
    'initial load exposes daily activity and history',
    () async {
      final previousDate = ActivityDateUtils.addDays(today, -1);

      repository.historyResult = Success(
        [
          DailyActivity(
            date: previousDate,
            dhikrOccurred: true,
          ),
        ],
      );

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );

      addTearDown(
        notifier.dispose,
      );

      await pumpEventQueue();

      expect(notifier.state.isLoading, isFalse);
      expect(notifier.state.dailyActivity?.date, today);
      expect(notifier.state.history, hasLength(1));
      expect(notifier.state.weeklyInsights, isNotNull);
      expect(notifier.state.monthlyInsights, isNotNull);
      expect(notifier.state.failure, isNull);
    },
  );

  test(
    'failed optimistic prayer save rolls back record',
    () async {
      repository.saveResult = const ResultFailure(
        ActivityFailure(
          'Write failed',
          code: 'activityWriteFailed',
        ),
      );

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );

      addTearDown(notifier.dispose);

      await pumpEventQueue();

      await notifier.togglePrayer(ActivityPrayerType.fajr);

      expect(
        notifier.state.dailyActivity
                ?.completedPrayers[ActivityPrayerType.fajr] ??
            false,
        isFalse,
      );
      expect(notifier.state.isSaving, isFalse);
      expect(notifier.state.failure?.code, 'activityWriteFailed');
    },
  );

  test(
    'duplicate interaction is ignored while save is pending',
    () async {
      final completer = Completer<Result<void, ActivityFailure>>();

      repository.pendingSave = completer;

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );

      addTearDown(notifier.dispose);

      await pumpEventQueue();

      final firstSave = notifier.togglePrayer(ActivityPrayerType.fajr);

      await pumpEventQueue();

      expect(notifier.state.isSaving, isTrue);

      await notifier.togglePrayer(ActivityPrayerType.dhuhr);

      expect(repository.saveCalls, 1);

      completer.complete(const Success(null));

      await firstSave;

      expect(notifier.state.isSaving, isFalse);
      expect(repository.saveCalls, 1);
    },
  );

  test(
    'history failure preserves daily record and surfaces secondary failure',
    () async {
      repository.historyResult = const ResultFailure(
        ActivityFailure(
          'History failed',
          code: 'historyReadFailed',
        ),
      );

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );

      addTearDown(notifier.dispose);

      await pumpEventQueue();

      expect(notifier.state.dailyActivity, isNotNull);
      expect(notifier.state.failure?.code, 'historyReadFailed');
    },
  );

  test(
    'supports toggling Quran, Dhikr, Fasting, mark all prayers, and notes',
    () async {
      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );
      addTearDown(notifier.dispose);
      await pumpEventQueue();

      await notifier.toggleQuranRead();
      expect(notifier.state.dailyActivity?.quranReadingOccurred, isTrue);

      // Undo Quran reading works cleanly
      await notifier.toggleQuranRead();
      expect(notifier.state.dailyActivity?.quranReadingOccurred, isFalse);

      await notifier.toggleDhikr();
      expect(notifier.state.dailyActivity?.dhikrOccurred, isTrue);

      await notifier.toggleFasting();
      expect(notifier.state.dailyActivity?.fastingOccurred, isTrue);

      await notifier.markAllPrayersCompleted();
      expect(notifier.state.dailyActivity?.completedPrayerCount, 5);

      await notifier.updateNote('  Alhamdulillah  ');
      expect(notifier.state.dailyActivity?.note, 'Alhamdulillah');
    },
  );

  test(
    'clearSelectedDay removes entries and restoreClearedDay restores them',
    () async {
      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );
      addTearDown(notifier.dispose);
      await pumpEventQueue();

      await notifier.togglePrayer(ActivityPrayerType.fajr);
      await notifier.updateNote('Morning reflection');
      expect(notifier.state.dailyActivity?.hasAnyRecordedActivity, isTrue);

      final cleared = await notifier.clearSelectedDay();
      expect(cleared, isTrue);
      expect(repository.deleteCalls, 1);
      expect(notifier.state.dailyActivity?.hasAnyRecordedActivity, isFalse);
      expect(notifier.state.lastClearedActivity?.note, 'Morning reflection');

      final restored = await notifier.restoreClearedDay();
      expect(restored, isTrue);
      expect(notifier.state.dailyActivity?.note, 'Morning reflection');
      expect(
        notifier.state.dailyActivity?.completedPrayers[ActivityPrayerType.fajr],
        isTrue,
      );
      expect(notifier.state.lastClearedActivity, isNull);
    },
  );

  test(
    'rejects future dates and isolates markQuranReadForToday when viewing past date',
    () async {
      final yesterday = ActivityDateUtils.addDays(today, -1);
      final tomorrow = ActivityDateUtils.addDays(today, 1);

      repository.recordsByDate[yesterday] = DailyActivity(
        date: yesterday,
        completedPrayers: const {ActivityPrayerType.asr: true},
      );
      repository.recordsByDate[today] = DailyActivity(date: today);

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );
      addTearDown(notifier.dispose);
      await pumpEventQueue();

      await notifier.loadDate(tomorrow);
      expect(notifier.state.failure?.code, 'invalidActivityDate');
      expect(notifier.state.selectedDate, today);

      await notifier.loadDate(yesterday);
      expect(notifier.state.selectedDate, yesterday);
      expect(notifier.state.isViewingToday, isFalse);

      // Quran bridge marks today without altering yesterday's open record
      await notifier.markQuranReadForToday();
      expect(notifier.state.dailyActivity?.date, yesterday);
      expect(notifier.state.dailyActivity?.quranReadingOccurred, isFalse);
      expect(repository.recordsByDate[today]?.quranReadingOccurred, isTrue);
    },
  );

  test(
    'syncTodayDate advances automatically when calendar day rolls over',
    () async {
      var activeToday = '2026-08-30';
      repository.recordsByDate['2026-08-30'] = const DailyActivity(
        date: '2026-08-30',
        dhikrOccurred: true,
      );
      repository.recordsByDate['2026-08-31'] = const DailyActivity(
        date: '2026-08-31',
      );

      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => activeToday,
      );
      addTearDown(notifier.dispose);
      await pumpEventQueue();

      expect(notifier.state.selectedDate, '2026-08-30');

      activeToday = '2026-08-31';
      await notifier.syncTodayDate('2026-08-31');

      expect(notifier.state.todayDate, '2026-08-31');
      expect(notifier.state.selectedDate, '2026-08-31');
      expect(notifier.state.isViewingToday, isTrue);
    },
  );

  test(
    'supports custom habit CRUD, toggling, and duplicate prevention',
    () async {
      final notifier = ActivityNotifier(
        repository,
        todayProvider: () => today,
      );
      addTearDown(notifier.dispose);
      await pumpEventQueue();

      final added = await notifier.addCustomHabit(
        title: 'Duha Prayer',
        icon: ActivityHabitIcon.sun,
      );
      expect(added, isTrue);
      expect(notifier.state.activeCustomHabits, hasLength(1));

      // Duplicate title rejected
      final duplicate = await notifier.addCustomHabit(title: 'duha prayer');
      expect(duplicate, isFalse);

      final habitId = notifier.state.activeCustomHabits.first.id;
      await notifier.toggleCustomHabit(habitId);
      expect(
        notifier.state.dailyActivity?.completedCustomHabits[habitId],
        isTrue,
      );

      final renamed = await notifier.renameCustomHabit(
        habitId: habitId,
        title: 'Morning Duha',
      );
      expect(renamed, isTrue);
      expect(notifier.state.activeCustomHabits.first.title, 'Morning Duha');

      final deleted = await notifier.deleteCustomHabit(habitId);
      expect(deleted, isTrue);
      expect(notifier.state.activeCustomHabits, isEmpty);
    },
  );
}
