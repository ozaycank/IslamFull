import 'package:injectable/injectable.dart';

import '../../../core/base/result.dart';
import '../domain/activity_models.dart';
import '../utils/activity_date_utils.dart';
import 'datasources/activity_local_data_source.dart';

@LazySingleton(
  as: ActivityRepository,
)
class ActivityRepositoryImpl implements ActivityRepository {
  static const String _customHabitsStorageKey = '_custom_habits';

  final ActivityLocalDataSource _dataSource;
  Future<void>? _writeTail;
  Future<Map<String, dynamic>>? _inFlightLoad;

  ActivityRepositoryImpl(
    this._dataSource,
  );

  Future<Map<String, dynamic>> _loadAllRecordsShared() {
    final active = _inFlightLoad;
    if (active != null) {
      return active;
    }

    final future = _dataSource.loadAllRecords();
    _inFlightLoad = future;
    future.whenComplete(() {
      if (identical(_inFlightLoad, future)) {
        _inFlightLoad = null;
      }
    });
    return future;
  }

  Future<T> _enqueueWrite<T>(Future<T> Function() action) {
    Future<T> run() {
      _inFlightLoad = null;
      return action();
    }

    final previous = _writeTail;
    final next = previous == null ? run() : previous.then((_) => run());
    final tail = next.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    _writeTail = tail;
    tail.whenComplete(() {
      if (identical(_writeTail, tail)) {
        _writeTail = null;
      }
    });
    return next;
  }

  @override
  Future<Result<DailyActivity, ActivityFailure>> getDailyActivity(
    String date,
  ) async {
    try {
      final allRecords = await _loadAllRecordsShared();

      if (!allRecords.containsKey(date)) {
        return Success(
          DailyActivity(
            date: date,
          ),
        );
      }

      final jsonRecord = allRecords[date];

      if (jsonRecord is! Map<String, dynamic>) {
        return const ResultFailure(
          ActivityFailure(
            'Failed to read activity',
            code: 'activityReadFailed',
          ),
        );
      }

      return Success(
        DailyActivity.fromJson(
          jsonRecord,
          fallbackDate: date,
        ),
      );
    } catch (_) {
      return const ResultFailure(
        ActivityFailure(
          'Failed to read activity',
          code: 'activityReadFailed',
        ),
      );
    }
  }

  @override
  Future<Result<List<DailyActivity>, ActivityFailure>>
      getAllActivities() async {
    try {
      final allRecords = await _loadAllRecordsShared();

      final activities = <DailyActivity>[];

      for (final entry in allRecords.entries) {
        // Reserved metadata entries (such as custom worship habits) share
        // the same consent-guarded storage map so consent withdrawal purges
        // everything atomically.
        if (entry.key.startsWith('_')) {
          continue;
        }

        final value = entry.value;

        if (value is! Map<String, dynamic>) {
          // Isolate a single malformed day record instead of failing the
          // entire worship history view.
          continue;
        }

        try {
          final parsed = DailyActivity.fromJson(
            value,
            fallbackDate: entry.key,
          );

          // Only surface days that actually contain recorded worship data or a
          // reflection note so unrecorded days are never confused with missed
          // days.
          if (parsed.hasAnyRecordedActivity) {
            activities.add(parsed);
          }
        } catch (_) {
          continue;
        }
      }

      activities.sort(
        (first, second) => second.date.compareTo(
          first.date,
        ),
      );

      return Success(
        activities,
      );
    } catch (_) {
      return const ResultFailure(
        ActivityFailure(
          'Failed to load history',
          code: 'activityHistoryFailed',
        ),
      );
    }
  }

  @override
  Future<Result<void, ActivityFailure>> saveDailyActivity(
    DailyActivity activity,
  ) {
    if (!ActivityDateUtils.isValidFormat(activity.date)) {
      return Future.value(
        const ResultFailure(
          ActivityFailure(
            'Invalid activity date.',
            code: 'invalidActivityDate',
          ),
        ),
      );
    }

    return _enqueueWrite(() async {
      try {
        final allRecords = await _dataSource.loadAllRecords();

        if (activity.hasAnyRecordedActivity) {
          allRecords[activity.date] = activity.toJson();
        } else {
          allRecords.remove(activity.date);
        }

        await _dataSource.saveAllRecords(
          allRecords,
        );

        return const Success(
          null,
        );
      } catch (_) {
        return const ResultFailure(
          ActivityFailure(
            'Failed to save activity',
            code: 'activityWriteFailed',
          ),
        );
      }
    });
  }

  @override
  Future<Result<void, ActivityFailure>> deleteDailyActivity(
    String date,
  ) {
    if (!ActivityDateUtils.isValidFormat(date)) {
      return Future.value(
        const ResultFailure(
          ActivityFailure(
            'Invalid activity date.',
            code: 'invalidActivityDate',
          ),
        ),
      );
    }

    return _enqueueWrite(() async {
      try {
        final allRecords = await _dataSource.loadAllRecords();

        if (!allRecords.containsKey(date)) {
          return const Success(null);
        }

        allRecords.remove(date);

        await _dataSource.saveAllRecords(allRecords);

        return const Success(null);
      } catch (_) {
        return const ResultFailure(
          ActivityFailure(
            'Failed to delete activity',
            code: 'activityWriteFailed',
          ),
        );
      }
    });
  }

  @override
  Future<Result<List<CustomWorshipHabit>, ActivityFailure>>
      getCustomHabits() async {
    try {
      final allRecords = await _loadAllRecordsShared();
      final rawHabits = allRecords[_customHabitsStorageKey];

      if (rawHabits == null) {
        return const Success(<CustomWorshipHabit>[]);
      }

      if (rawHabits is! List) {
        return const Success(<CustomWorshipHabit>[]);
      }

      final habits = <CustomWorshipHabit>[];
      final seenIds = <String>{};

      for (final item in rawHabits) {
        if (item is! Map<String, dynamic>) {
          continue;
        }
        try {
          final parsed = CustomWorshipHabit.fromJson(item);
          if (seenIds.add(parsed.id)) {
            habits.add(parsed);
          }
        } catch (_) {
          // Skip malformed entries rather than failing the whole activity view.
        }
      }

      return Success(List.unmodifiable(habits));
    } catch (_) {
      return const ResultFailure(
        ActivityFailure(
          'Failed to load custom habits',
          code: 'activityReadFailed',
        ),
      );
    }
  }

  @override
  Future<Result<void, ActivityFailure>> saveCustomHabits(
    List<CustomWorshipHabit> habits,
  ) {
    return _enqueueWrite(() async {
      try {
        final allRecords = await _dataSource.loadAllRecords();

        if (habits.isEmpty) {
          allRecords.remove(_customHabitsStorageKey);
        } else {
          allRecords[_customHabitsStorageKey] =
              habits.map((habit) => habit.toJson()).toList();
        }

        await _dataSource.saveAllRecords(allRecords);

        return const Success(null);
      } catch (_) {
        return const ResultFailure(
          ActivityFailure(
            'Failed to save custom habits',
            code: 'activityWriteFailed',
          ),
        );
      }
    });
  }
}
