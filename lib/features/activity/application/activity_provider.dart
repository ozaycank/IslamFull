import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/base/result.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/privacy/religious_progress_consent_provider.dart';
import '../../prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import '../../quran/application/providers/quran_progress_provider.dart';
import '../domain/activity_models.dart';
import '../domain/activity_prayer_type.dart';
import '../domain/activity_statistics.dart';
import '../utils/activity_date_utils.dart';

class ActivityState {
  final bool isLoading;
  final bool isSaving;
  final String todayDate;
  final String selectedDate;
  final DailyActivity? dailyActivity;
  final List<DailyActivity> history;
  final List<CustomWorshipHabit> customHabits;
  final ActivityStatistics? statistics;
  final ActivityPeriodInsights? weeklyInsights;
  final ActivityPeriodInsights? monthlyInsights;
  final DailyActivity? lastClearedActivity;
  final ActivityFailure? failure;

  const ActivityState({
    this.isLoading = false,
    this.isSaving = false,
    this.todayDate = '',
    this.selectedDate = '',
    this.dailyActivity,
    this.history = const [],
    this.customHabits = const [],
    this.statistics,
    this.weeklyInsights,
    this.monthlyInsights,
    this.lastClearedActivity,
    this.failure,
  });

  bool get isViewingToday =>
      selectedDate.isEmpty || todayDate.isEmpty || selectedDate == todayDate;

  List<CustomWorshipHabit> get activeCustomHabits =>
      customHabits.where((habit) => !habit.isArchived).toList(growable: false);

  Map<String, DailyActivity> get recordsByDate => {
        for (final entry in history)
          if (entry.hasAnyRecordedActivity) entry.date: entry,
      };

  ActivityState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? todayDate,
    String? selectedDate,
    DailyActivity? Function()? dailyActivity,
    List<DailyActivity>? history,
    List<CustomWorshipHabit>? customHabits,
    ActivityStatistics? Function()? statistics,
    ActivityPeriodInsights? Function()? weeklyInsights,
    ActivityPeriodInsights? Function()? monthlyInsights,
    DailyActivity? Function()? lastClearedActivity,
    ActivityFailure? Function()? failure,
  }) {
    return ActivityState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      todayDate: todayDate ?? this.todayDate,
      selectedDate: selectedDate ?? this.selectedDate,
      dailyActivity:
          dailyActivity != null ? dailyActivity() : this.dailyActivity,
      history: history ?? this.history,
      customHabits: customHabits ?? this.customHabits,
      statistics: statistics != null ? statistics() : this.statistics,
      weeklyInsights:
          weeklyInsights != null ? weeklyInsights() : this.weeklyInsights,
      monthlyInsights:
          monthlyInsights != null ? monthlyInsights() : this.monthlyInsights,
      lastClearedActivity: lastClearedActivity != null
          ? lastClearedActivity()
          : this.lastClearedActivity,
      failure: failure != null ? failure() : this.failure,
    );
  }
}

class ActivityNotifier extends StateNotifier<ActivityState> {
  final ActivityRepository _repository;
  final String Function() _todayProvider;

  String _currentDate;
  String _todayDate;
  int _loadGeneration = 0;

  ActivityNotifier(
    this._repository, {
    String Function()? todayProvider,
  })  : _todayProvider = todayProvider ?? ActivityDateUtils.today,
        _todayDate = (todayProvider ?? ActivityDateUtils.today)(),
        _currentDate = (todayProvider ?? ActivityDateUtils.today)(),
        super(
          ActivityState(
            todayDate: (todayProvider ?? ActivityDateUtils.today)(),
            selectedDate: (todayProvider ?? ActivityDateUtils.today)(),
          ),
        ) {
    unawaited(
      loadDate(
        _currentDate,
      ),
    );
  }

  /// Called when the prayer-location calendar day changes (for example at
  /// midnight or when resuming on a new day). If the user was looking at the
  /// previous "today", advances automatically to the new day.
  Future<void> syncTodayDate(String nextTodayDate) async {
    if (!ActivityDateUtils.isValidFormat(nextTodayDate) ||
        nextTodayDate == _todayDate) {
      return;
    }

    final wasViewingToday = _currentDate == _todayDate;
    _todayDate = nextTodayDate;

    if (wasViewingToday) {
      await loadDate(nextTodayDate);
      return;
    }

    final recomputed = _computeAnalytics(
      state.history,
      state.customHabits,
      _todayDate,
    );

    state = state.copyWith(
      todayDate: _todayDate,
      statistics: () => recomputed.statistics,
      weeklyInsights: () => recomputed.weekly,
      monthlyInsights: () => recomputed.monthly,
    );
  }

  Future<void> loadToday() {
    final freshToday = _todayProvider();
    if (ActivityDateUtils.isValidFormat(freshToday)) {
      _todayDate = freshToday;
    }
    return loadDate(_todayDate);
  }

  Future<void> loadDate(
    String date,
  ) async {
    if (!ActivityDateUtils.isValidFormat(date) ||
        ActivityDateUtils.isFutureDate(date, _todayDate)) {
      state = state.copyWith(
        isLoading: false,
        failure: () => const ActivityFailure(
          'Invalid activity date.',
          code: 'invalidActivityDate',
        ),
      );

      return;
    }

    final requestGeneration = ++_loadGeneration;
    final dateChanged = date != _currentDate;

    _currentDate = date;

    state = state.copyWith(
      isLoading: true,
      todayDate: _todayDate,
      selectedDate: date,
      dailyActivity: dateChanged ? () => null : null,
      failure: () => null,
    );

    try {
      final results = await Future.wait<Object>([
        _repository.getDailyActivity(date),
        _repository.getAllActivities(),
        _repository.getCustomHabits(),
      ]);

      final activityResult = results[0] as Result<DailyActivity, ActivityFailure>;
      final historyResult =
          results[1] as Result<List<DailyActivity>, ActivityFailure>;
      final habitsResult =
          results[2] as Result<List<CustomWorshipHabit>, ActivityFailure>;

      if (!mounted || requestGeneration != _loadGeneration) {
        return;
      }

      var nextHistory = state.history;
      var nextHabits = state.customHabits;
      ActivityFailure? secondaryFailure;

      switch (habitsResult) {
        case Success(value: final habits):
          nextHabits = List.unmodifiable(habits);
        case ResultFailure(failure: final error):
          secondaryFailure ??= error;
      }

      switch (historyResult) {
        case Success(value: final history):
          nextHistory = List.unmodifiable(history);
        case ResultFailure(failure: final error):
          secondaryFailure = error;
      }

      final analytics = _computeAnalytics(
        nextHistory,
        nextHabits,
        _todayDate,
      );

      switch (activityResult) {
        case Success(value: final activity):
          state = state.copyWith(
            isLoading: false,
            todayDate: _todayDate,
            selectedDate: date,
            dailyActivity: () => activity,
            history: nextHistory,
            customHabits: nextHabits,
            statistics: () => analytics.statistics,
            weeklyInsights: () => analytics.weekly,
            monthlyInsights: () => analytics.monthly,
            failure: () => secondaryFailure,
          );

        case ResultFailure(failure: final error):
          state = state.copyWith(
            isLoading: false,
            todayDate: _todayDate,
            selectedDate: date,
            history: nextHistory,
            customHabits: nextHabits,
            statistics: () => analytics.statistics,
            weeklyInsights: () => analytics.weekly,
            monthlyInsights: () => analytics.monthly,
            failure: () => error,
          );
      }
    } catch (_) {
      if (!mounted || requestGeneration != _loadGeneration) {
        return;
      }

      state = state.copyWith(
        isLoading: false,
        failure: () => const ActivityFailure(
          'Failed to load activity data.',
          code: 'activityReadFailed',
        ),
      );
    }
  }

  Future<void> togglePrayer(
    ActivityPrayerType prayer,
  ) async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    final currentStatus = currentActivity.completedPrayers[prayer] ?? false;

    final updatedPrayers = Map<ActivityPrayerType, bool>.from(
      currentActivity.completedPrayers,
    );

    updatedPrayers[prayer] = !currentStatus;

    final updatedActivity = currentActivity.copyWith(
      completedPrayers: updatedPrayers,
    );

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: updatedActivity,
    );
  }

  Future<void> markAllPrayersCompleted() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    if (currentActivity.completedPrayerCount ==
        ActivityPrayerType.values.length) {
      return;
    }

    final allCompleted = <ActivityPrayerType, bool>{
      for (final prayer in ActivityPrayerType.values) prayer: true,
    };

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: currentActivity.copyWith(completedPrayers: allCompleted),
    );
  }

  Future<void> toggleQuranRead() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    final updatedActivity = currentActivity.copyWith(
      quranReadingOccurred: !currentActivity.quranReadingOccurred,
    );

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: updatedActivity,
    );
  }

  Future<void> markQuranRead() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null ||
        currentActivity.quranReadingOccurred ||
        state.isSaving ||
        state.isLoading) {
      return;
    }

    final updatedActivity = currentActivity.copyWith(
      quranReadingOccurred: true,
    );

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: updatedActivity,
    );
  }

  /// Marks Quran reading specifically for today's date (used by the Quran
  /// reader bridge so reading the Quran never modifies a past date currently
  /// open on the Activity screen).
  Future<void> markQuranReadForToday() async {
    final freshToday = _todayProvider();
    if (ActivityDateUtils.isValidFormat(freshToday)) {
      _todayDate = freshToday;
    }

    if (_currentDate == _todayDate && state.dailyActivity != null) {
      await markQuranRead();
      return;
    }

    if (state.isSaving) {
      return;
    }

    final todayResult = await _repository.getDailyActivity(_todayDate);
    if (!mounted || todayResult is! Success<DailyActivity, ActivityFailure>) {
      return;
    }

    final todayActivity = todayResult.value;
    if (todayActivity.quranReadingOccurred) {
      return;
    }

    final updatedToday = todayActivity.copyWith(quranReadingOccurred: true);
    final saveResult = await _repository.saveDailyActivity(updatedToday);
    if (!mounted) {
      return;
    }
    if (saveResult is Success<void, ActivityFailure>) {
      final updatedHistory = _upsertHistory(state.history, updatedToday);
      final analytics = _computeAnalytics(
        updatedHistory,
        state.customHabits,
        _todayDate,
      );
      state = state.copyWith(
        todayDate: _todayDate,
        history: updatedHistory,
        statistics: () => analytics.statistics,
        weeklyInsights: () => analytics.weekly,
        monthlyInsights: () => analytics.monthly,
      );
    }
  }

  Future<void> toggleDhikr() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: currentActivity.copyWith(
        dhikrOccurred: !currentActivity.dhikrOccurred,
      ),
    );
  }

  Future<void> toggleFasting() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: currentActivity.copyWith(
        fastingOccurred: !currentActivity.fastingOccurred,
      ),
    );
  }

  Future<void> toggleCustomHabit(String habitId) async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    final updatedMap = Map<String, bool>.from(
      currentActivity.completedCustomHabits,
    );
    final nextValue = !(updatedMap[habitId] ?? false);

    if (nextValue) {
      updatedMap[habitId] = true;
    } else {
      updatedMap.remove(habitId);
    }

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: currentActivity.copyWith(
        completedCustomHabits: updatedMap,
      ),
    );
  }

  Future<void> updateNote(String rawNote) async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null || state.isSaving || state.isLoading) {
      return;
    }

    var trimmed = rawNote.trim();
    if (trimmed.length > DailyActivity.maxNoteLength) {
      trimmed = trimmed.substring(0, DailyActivity.maxNoteLength);
    }

    if (trimmed == currentActivity.note) {
      return;
    }

    await _saveActivityUpdate(
      previousActivity: currentActivity,
      updatedActivity: currentActivity.copyWith(note: trimmed),
    );
  }

  /// Removes the selected day's record so it returns cleanly to an unrecorded
  /// state, while keeping [ActivityState.lastClearedActivity] for 1-tap undo.
  Future<bool> clearSelectedDay() async {
    final currentActivity = state.dailyActivity;

    if (currentActivity == null ||
        !currentActivity.hasAnyRecordedActivity ||
        state.isSaving ||
        state.isLoading) {
      return false;
    }

    _loadGeneration++;

    final emptyDay = DailyActivity(date: currentActivity.date);

    state = state.copyWith(
      isSaving: true,
      dailyActivity: () => emptyDay,
      failure: () => null,
    );

    try {
      final result = await _repository.deleteDailyActivity(
        currentActivity.date,
      );

      if (!mounted) {
        return result is Success<void, ActivityFailure>;
      }

      switch (result) {
        case Success():
          final updatedHistory = _upsertHistory(state.history, emptyDay);
          final analytics = _computeAnalytics(
            updatedHistory,
            state.customHabits,
            _todayDate,
          );

          state = state.copyWith(
            isSaving: false,
            dailyActivity: () => emptyDay,
            history: updatedHistory,
            statistics: () => analytics.statistics,
            weeklyInsights: () => analytics.weekly,
            monthlyInsights: () => analytics.monthly,
            lastClearedActivity: () => currentActivity,
            failure: () => null,
          );
          return true;

        case ResultFailure(failure: final error):
          state = state.copyWith(
            isSaving: false,
            dailyActivity: () => currentActivity,
            failure: () => error,
          );
          return false;
      }
    } catch (_) {
      if (!mounted) {
        return false;
      }

      state = state.copyWith(
        isSaving: false,
        dailyActivity: () => currentActivity,
        failure: () => const ActivityFailure(
          'Failed to delete activity.',
          code: 'activityWriteFailed',
        ),
      );
      return false;
    }
  }

  Future<bool> restoreClearedDay() async {
    final cleared = state.lastClearedActivity;
    if (cleared == null || state.isSaving || state.isLoading) {
      return false;
    }

    final previous = state.dailyActivity ?? DailyActivity(date: cleared.date);

    if (state.selectedDate == cleared.date) {
      await _saveActivityUpdate(
        previousActivity: previous,
        updatedActivity: cleared,
        clearUndoSnapshot: true,
      );
      return mounted && state.failure == null;
    }

    final result = await _repository.saveDailyActivity(cleared);
    if (!mounted) {
      return result is Success<void, ActivityFailure>;
    }
    if (result is Success<void, ActivityFailure>) {
      final updatedHistory = _upsertHistory(state.history, cleared);
      final analytics = _computeAnalytics(
        updatedHistory,
        state.customHabits,
        _todayDate,
      );
      state = state.copyWith(
        history: updatedHistory,
        statistics: () => analytics.statistics,
        weeklyInsights: () => analytics.weekly,
        monthlyInsights: () => analytics.monthly,
        lastClearedActivity: () => null,
      );
      return true;
    }
    return false;
  }

  Future<bool> addCustomHabit({
    required String title,
    ActivityHabitIcon icon = ActivityHabitIcon.sparkle,
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty || state.isSaving || state.isLoading) {
      return false;
    }

    final safeTitle = trimmed.length > CustomWorshipHabit.maxTitleLength
        ? trimmed.substring(0, CustomWorshipHabit.maxTitleLength)
        : trimmed;

    // Prevent duplicate active habits with the exact same name.
    final duplicateExists = state.activeCustomHabits.any(
      (habit) => habit.title.toLowerCase() == safeTitle.toLowerCase(),
    );
    if (duplicateExists) {
      return false;
    }

    final id = 'habit_${DateTime.now().microsecondsSinceEpoch}';
    final nextHabits = List<CustomWorshipHabit>.unmodifiable([
      ...state.customHabits,
      CustomWorshipHabit(
        id: id,
        title: safeTitle,
        icon: icon,
      ),
    ]);

    return _persistCustomHabits(nextHabits);
  }

  Future<bool> renameCustomHabit({
    required String habitId,
    required String title,
    ActivityHabitIcon? icon,
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty || state.isSaving || state.isLoading) {
      return false;
    }

    final safeTitle = trimmed.length > CustomWorshipHabit.maxTitleLength
        ? trimmed.substring(0, CustomWorshipHabit.maxTitleLength)
        : trimmed;

    final nextHabits = state.customHabits.map((habit) {
      if (habit.id != habitId) {
        return habit;
      }
      return habit.copyWith(
        title: safeTitle,
        icon: icon ?? habit.icon,
      );
    }).toList(growable: false);

    return _persistCustomHabits(List.unmodifiable(nextHabits));
  }

  Future<bool> deleteCustomHabit(String habitId) async {
    if (state.isSaving || state.isLoading) {
      return false;
    }

    final nextHabits = state.customHabits
        .where((habit) => habit.id != habitId)
        .toList(growable: false);

    return _persistCustomHabits(List.unmodifiable(nextHabits));
  }

  Future<bool> _persistCustomHabits(
    List<CustomWorshipHabit> nextHabits,
  ) async {
    final previousHabits = state.customHabits;

    state = state.copyWith(
      isSaving: true,
      customHabits: nextHabits,
      failure: () => null,
    );

    try {
      final result = await _repository.saveCustomHabits(nextHabits);

      if (!mounted) {
        return result is Success<void, ActivityFailure>;
      }

      switch (result) {
        case Success():
          final analytics = _computeAnalytics(
            state.history,
            nextHabits,
            _todayDate,
          );
          state = state.copyWith(
            isSaving: false,
            customHabits: nextHabits,
            statistics: () => analytics.statistics,
            weeklyInsights: () => analytics.weekly,
            monthlyInsights: () => analytics.monthly,
            failure: () => null,
          );
          return true;

        case ResultFailure(failure: final error):
          state = state.copyWith(
            isSaving: false,
            customHabits: previousHabits,
            failure: () => error,
          );
          return false;
      }
    } catch (_) {
      if (!mounted) {
        return false;
      }

      state = state.copyWith(
        isSaving: false,
        customHabits: previousHabits,
        failure: () => const ActivityFailure(
          'Failed to save custom habits.',
          code: 'activityWriteFailed',
        ),
      );
      return false;
    }
  }

  Future<void> _saveActivityUpdate({
    required DailyActivity previousActivity,
    required DailyActivity updatedActivity,
    bool clearUndoSnapshot = false,
  }) async {
    _loadGeneration++;

    state = state.copyWith(
      isSaving: true,
      dailyActivity: () => updatedActivity,
      failure: () => null,
    );

    try {
      final result = await _repository.saveDailyActivity(
        updatedActivity,
      );

      if (!mounted) {
        return;
      }

      switch (result) {
        case Success():
          final updatedHistory = _upsertHistory(
            state.history,
            updatedActivity,
          );

          final analytics = _computeAnalytics(
            updatedHistory,
            state.customHabits,
            _todayDate,
          );

          state = state.copyWith(
            isSaving: false,
            dailyActivity: () => updatedActivity,
            history: updatedHistory,
            statistics: () => analytics.statistics,
            weeklyInsights: () => analytics.weekly,
            monthlyInsights: () => analytics.monthly,
            lastClearedActivity: clearUndoSnapshot ? () => null : null,
            failure: () => null,
          );

        case ResultFailure(failure: final error):
          state = state.copyWith(
            isSaving: false,
            dailyActivity: () => previousActivity,
            failure: () => error,
          );
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      state = state.copyWith(
        isSaving: false,
        dailyActivity: () => previousActivity,
        failure: () => const ActivityFailure(
          'Failed to save activity.',
          code: 'activityWriteFailed',
        ),
      );
    }
  }

  ({
    ActivityStatistics statistics,
    ActivityPeriodInsights weekly,
    ActivityPeriodInsights monthly,
  }) _computeAnalytics(
    List<DailyActivity> history,
    List<CustomWorshipHabit> habits,
    String todayStr,
  ) {
    return (
      statistics: ActivityStatisticsCalculator.calculate(
        history,
        todayStr,
      ),
      weekly: ActivityInsightsCalculator.calculate(
        records: history,
        todayStr: todayStr,
        period: ActivityInsightsPeriod.week,
        activeHabits: habits,
      ),
      monthly: ActivityInsightsCalculator.calculate(
        records: history,
        todayStr: todayStr,
        period: ActivityInsightsPeriod.month,
        activeHabits: habits,
      ),
    );
  }

  List<DailyActivity> _upsertHistory(
    List<DailyActivity> currentHistory,
    DailyActivity activity,
  ) {
    final updated = List<DailyActivity>.from(currentHistory);

    final existingIndex = updated.indexWhere(
      (entry) => entry.date == activity.date,
    );

    if (!activity.hasAnyRecordedActivity) {
      if (existingIndex >= 0) {
        updated.removeAt(existingIndex);
      }
    } else if (existingIndex >= 0) {
      updated[existingIndex] = activity;
    } else {
      updated.add(activity);
    }

    updated.sort((a, b) => b.date.compareTo(a.date));

    return List.unmodifiable(updated);
  }
}

/// Tracks only the civil calendar date (`YYYY-MM-DD`) in the active prayer
/// location timezone so Activity stays aligned with prayer times across
/// timezones and midnight transitions without rebuilding every second.
final activityTodayDateProvider = Provider<String>((ref) {
  return ref.watch(
    prayerTargetTimeProvider.select(ActivityDateUtils.normalizeDate),
  );
});

final activityNotifierProvider =
    StateNotifierProvider<ActivityNotifier, ActivityState>(
  (ref) {
    ref.watch(
      religiousProgressConsentProvider.select(
        (state) => state.granted,
      ),
    );

    var disposed = false;
    ref.onDispose(() {
      disposed = true;
    });

    final initialToday = ref.read(activityTodayDateProvider);

    final notifier = ActivityNotifier(
      getIt<ActivityRepository>(),
      todayProvider: () =>
          disposed ? ActivityDateUtils.today() : ref.read(activityTodayDateProvider),
    );

    ref.listen<String>(
      activityTodayDateProvider,
      (previous, next) {
        if (!disposed && previous != next) {
          unawaited(notifier.syncTodayDate(next));
        }
      },
    );

    // Ensure initial today is in sync if it differed from wall clock.
    if (ActivityDateUtils.isValidFormat(initialToday)) {
      unawaited(notifier.syncTodayDate(initialToday));
    }

    return notifier;
  },
);

final quranActivityBridgeProvider = Provider<void>(
  (ref) {
    ref.listen(
      quranProgressNotifierProvider,
      (
        previous,
        next,
      ) {
        if (next.lastRead == null) {
          return;
        }

        final consentGranted = ref
            .read(
              religiousProgressConsentProvider,
            )
            .granted;

        if (!consentGranted) {
          return;
        }

        final previousLastRead = previous?.lastRead;

        final isInitialLoad = previousLastRead == null;

        final ayahAdvanced =
            previousLastRead?.ayahNumber != next.lastRead?.ayahNumber;

        final surahAdvanced =
            previousLastRead?.surahNumber != next.lastRead?.surahNumber;

        if (!isInitialLoad && (ayahAdvanced || surahAdvanced)) {
          unawaited(
            ref
                .read(
                  activityNotifierProvider.notifier,
                )
                .markQuranReadForToday(),
          );
        }
      },
    );
  },
);
