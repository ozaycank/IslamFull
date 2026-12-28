import 'package:equatable/equatable.dart';

import '../../../core/base/result.dart';
import '../../../core/errors/failure.dart';
import '../utils/activity_date_utils.dart';
import 'activity_prayer_type.dart';

class ActivityFailure extends Failure {
  const ActivityFailure(
    super.message, {
    super.code,
  });
}

/// Safe, constant-mapped icon keys for user-defined personal worship habits.
enum ActivityHabitIcon {
  sparkle,
  sun,
  moon,
  heart,
  book,
  charity;

  static ActivityHabitIcon fromName(String? raw) {
    for (final icon in ActivityHabitIcon.values) {
      if (icon.name == raw) {
        return icon;
      }
    }
    return ActivityHabitIcon.sparkle;
  }
}

/// Optional user-defined personal worship habit (e.g. Duha, Tahajjud, Charity).
class CustomWorshipHabit extends Equatable {
  static const int maxTitleLength = 48;

  final String id;
  final String title;
  final ActivityHabitIcon icon;
  final bool isArchived;

  const CustomWorshipHabit({
    required this.id,
    required this.title,
    this.icon = ActivityHabitIcon.sparkle,
    this.isArchived = false,
  });

  CustomWorshipHabit copyWith({
    String? id,
    String? title,
    ActivityHabitIcon? icon,
    bool? isArchived,
  }) {
    return CustomWorshipHabit(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      isArchived: isArchived ?? this.isArchived,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'icon': icon.name,
      if (isArchived) 'archived': true,
    };
  }

  factory CustomWorshipHabit.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'];
    final rawTitle = json['title'];

    if (rawId is! String || rawId.trim().isEmpty) {
      throw const FormatException('Invalid custom habit id.');
    }

    if (rawTitle is! String || rawTitle.trim().isEmpty) {
      throw const FormatException('Invalid custom habit title.');
    }

    final normalizedTitle = rawTitle.trim();
    final safeTitle = normalizedTitle.length > maxTitleLength
        ? normalizedTitle.substring(0, maxTitleLength)
        : normalizedTitle;

    return CustomWorshipHabit(
      id: rawId.trim(),
      title: safeTitle,
      icon: ActivityHabitIcon.fromName(json['icon'] as String?),
      isArchived: json['archived'] == true,
    );
  }

  @override
  List<Object?> get props => [id, title, icon, isArchived];
}

class DailyActivity extends Equatable {
  static const int maxNoteLength = 300;

  final String date;
  final Map<ActivityPrayerType, bool> completedPrayers;
  final bool quranReadingOccurred;
  final bool dhikrOccurred;
  final bool fastingOccurred;
  final Map<String, bool> completedCustomHabits;
  final String note;

  const DailyActivity({
    required this.date,
    this.completedPrayers = const {},
    this.quranReadingOccurred = false,
    this.dhikrOccurred = false,
    this.fastingOccurred = false,
    this.completedCustomHabits = const {},
    this.note = '',
  });

  int get completedPrayerCount =>
      completedPrayers.values.where((completed) => completed).length;

  int get completedCustomHabitCount =>
      completedCustomHabits.values.where((completed) => completed).length;

  /// True only when at least one worship entry or personal reflection note
  /// has been explicitly recorded by the user for this calendar date.
  bool get hasAnyRecordedActivity =>
      completedPrayerCount > 0 ||
      quranReadingOccurred ||
      dhikrOccurred ||
      fastingOccurred ||
      completedCustomHabitCount > 0 ||
      note.trim().isNotEmpty;

  /// Count of recorded worship items (prayers + core practices + active custom
  /// habits) for calm progress display.
  int totalRecordedCount({Iterable<String>? activeHabitIds}) {
    var count = completedPrayerCount;
    if (quranReadingOccurred) count++;
    if (dhikrOccurred) count++;
    if (fastingOccurred) count++;

    if (activeHabitIds == null) {
      count += completedCustomHabitCount;
    } else {
      for (final habitId in activeHabitIds) {
        if (completedCustomHabits[habitId] == true) {
          count++;
        }
      }
    }
    return count;
  }

  DailyActivity copyWith({
    String? date,
    Map<ActivityPrayerType, bool>? completedPrayers,
    bool? quranReadingOccurred,
    bool? dhikrOccurred,
    bool? fastingOccurred,
    Map<String, bool>? completedCustomHabits,
    String? note,
  }) {
    return DailyActivity(
      date: date ?? this.date,
      completedPrayers: completedPrayers ?? this.completedPrayers,
      quranReadingOccurred: quranReadingOccurred ?? this.quranReadingOccurred,
      dhikrOccurred: dhikrOccurred ?? this.dhikrOccurred,
      fastingOccurred: fastingOccurred ?? this.fastingOccurred,
      completedCustomHabits:
          completedCustomHabits ?? this.completedCustomHabits,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() {
    final activeHabits = <String, bool>{
      for (final entry in completedCustomHabits.entries)
        if (entry.value) entry.key: true,
    };
    final trimmedNote = note.trim();

    return {
      'date': date,
      'prayers': completedPrayers.map(
        (key, value) => MapEntry(key.name, value),
      ),
      'quran': quranReadingOccurred,
      if (dhikrOccurred) 'dhikr': true,
      if (fastingOccurred) 'fasting': true,
      if (activeHabits.isNotEmpty) 'customHabits': activeHabits,
      if (trimmedNote.isNotEmpty) 'note': trimmedNote,
    };
  }

  factory DailyActivity.fromJson(
    Map<String, dynamic> json, {
    String? fallbackDate,
  }) {
    final rawPrayers = json['prayers'];

    if (rawPrayers != null && rawPrayers is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid activity prayer data.',
      );
    }

    final prayersMap = rawPrayers as Map<String, dynamic>? ?? {};
    final parsedPrayers = <ActivityPrayerType, bool>{};

    for (final entry in prayersMap.entries) {
      try {
        final prayerType = ActivityPrayerType.values.firstWhere(
          (type) => type.name == entry.key,
        );

        if (entry.value is bool) {
          parsedPrayers[prayerType] = entry.value as bool;
        }
      } catch (_) {
        // Unknown prayer identifiers from a future application version
        // are intentionally ignored for forward compatibility.
      }
    }

    for (final prayer in ActivityPrayerType.values) {
      parsedPrayers.putIfAbsent(prayer, () => false);
    }

    final parsedCustomHabits = <String, bool>{};
    final rawCustomHabits = json['customHabits'];
    if (rawCustomHabits is Map<String, dynamic>) {
      for (final entry in rawCustomHabits.entries) {
        if (entry.key.trim().isNotEmpty && entry.value == true) {
          parsedCustomHabits[entry.key.trim()] = true;
        }
      }
    }

    final rawNote = json['note'];
    var safeNote = rawNote is String ? rawNote.trim() : '';
    if (safeNote.length > maxNoteLength) {
      safeNote = safeNote.substring(0, maxNoteLength);
    }

    final rawDate = json['date'];
    late final String safeDate;

    if (rawDate is String && ActivityDateUtils.isValidFormat(rawDate)) {
      safeDate = rawDate;
    } else if (fallbackDate != null) {
      if (!ActivityDateUtils.isValidFormat(fallbackDate)) {
        throw const FormatException('Invalid activity date.');
      }
      safeDate = fallbackDate;
    } else {
      safeDate = ActivityDateUtils.today();
    }

    return DailyActivity(
      date: safeDate,
      completedPrayers: parsedPrayers,
      quranReadingOccurred: json['quran'] == true,
      dhikrOccurred: json['dhikr'] == true,
      fastingOccurred: json['fasting'] == true,
      completedCustomHabits: parsedCustomHabits,
      note: safeNote,
    );
  }

  @override
  List<Object?> get props => [
        date,
        completedPrayers,
        quranReadingOccurred,
        dhikrOccurred,
        fastingOccurred,
        completedCustomHabits,
        note,
      ];
}

abstract class ActivityRepository {
  Future<Result<DailyActivity, ActivityFailure>> getDailyActivity(
    String date,
  );

  Future<Result<List<DailyActivity>, ActivityFailure>> getAllActivities();

  Future<Result<void, ActivityFailure>> saveDailyActivity(
    DailyActivity activity,
  );

  Future<Result<void, ActivityFailure>> deleteDailyActivity(
    String date,
  );

  Future<Result<List<CustomWorshipHabit>, ActivityFailure>> getCustomHabits();

  Future<Result<void, ActivityFailure>> saveCustomHabits(
    List<CustomWorshipHabit> habits,
  );
}
