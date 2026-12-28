// ignore_for_file: avoid_relative_lib_imports
import 'package:flutter_test/flutter_test.dart';

import '../../../../lib/features/activity/domain/activity_models.dart';
import '../../../../lib/features/activity/domain/activity_prayer_type.dart';
import '../../../../lib/features/activity/utils/activity_date_utils.dart';

void main() {
  group('DailyActivity Domain Model Tests', () {
    test('Should return default values correctly', () {
      const activity = DailyActivity(date: '2026-08-30');
      expect(activity.date, '2026-08-30');
      expect(activity.quranReadingOccurred, false);
      expect(activity.dhikrOccurred, false);
      expect(activity.fastingOccurred, false);
      expect(activity.completedPrayers.isEmpty, true);
      expect(activity.completedCustomHabits.isEmpty, true);
      expect(activity.note, '');
      expect(activity.hasAnyRecordedActivity, false);
    });

    test('Should serialize to JSON correctly with backwards-compatible keys',
        () {
      const activity = DailyActivity(
        date: '2026-08-30',
        completedPrayers: {ActivityPrayerType.fajr: true},
        quranReadingOccurred: true,
        dhikrOccurred: true,
        fastingOccurred: true,
        completedCustomHabits: {'habit_1': true, 'habit_off': false},
        note: '  Grateful today  ',
      );

      final json = activity.toJson();
      expect(json['date'], '2026-08-30');
      expect(json['quran'], true);
      expect((json['prayers'] as Map)['fajr'], true);
      expect(json['dhikr'], true);
      expect(json['fasting'], true);
      expect(json['customHabits'], {'habit_1': true});
      expect(json['note'], 'Grateful today');
    });

    test('Should deserialize legacy v2 JSON without new optional fields', () {
      final legacyJson = {
        'date': '2026-08-25',
        'prayers': {
          'fajr': true,
          'dhuhr': true,
          'asr': false,
          'maghrib': false,
          'isha': false,
        },
        'quran': true,
      };

      final activity = DailyActivity.fromJson(legacyJson);
      expect(activity.date, '2026-08-25');
      expect(activity.completedPrayerCount, 2);
      expect(activity.quranReadingOccurred, true);
      expect(activity.dhikrOccurred, false);
      expect(activity.fastingOccurred, false);
      expect(activity.completedCustomHabits, isEmpty);
      expect(activity.note, '');
      expect(activity.hasAnyRecordedActivity, true);
    });

    test('Should safely deserialize missing fields from corrupted JSON', () {
      final corruptedJson = {
        'date': 'invalid_date_format',
        'prayers': {'unknown_prayer': true},
      };

      final activity = DailyActivity.fromJson(corruptedJson);
      expect(activity.date.isNotEmpty, true);
      expect(activity.completedPrayers[ActivityPrayerType.fajr], false);
    });

    test('Note alone counts as recorded activity and truncates past limit', () {
      final longNote = 'a' * 400;
      final parsed = DailyActivity.fromJson({
        'date': '2026-08-30',
        'note': longNote,
      });

      expect(parsed.hasAnyRecordedActivity, isTrue);
      expect(parsed.note.length, DailyActivity.maxNoteLength);
    });
  });

  group('CustomWorshipHabit Tests', () {
    test('Serializes and deserializes cleanly', () {
      const habit = CustomWorshipHabit(
        id: 'habit_duha',
        title: 'Duha Prayer',
        icon: ActivityHabitIcon.sun,
      );

      final restored = CustomWorshipHabit.fromJson(habit.toJson());
      expect(restored, habit);
    });

    test('Falls back to sparkle icon for unknown icon name', () {
      final restored = CustomWorshipHabit.fromJson(const {
        'id': 'h1',
        'title': 'Charity',
        'icon': 'unknown_future_icon',
      });

      expect(restored.icon, ActivityHabitIcon.sparkle);
    });
  });

  group('ActivityDateUtils Tests', () {
    test('Validates real calendar dates including leap years', () {
      expect(ActivityDateUtils.isValidFormat('2026-08-30'), isTrue);
      expect(ActivityDateUtils.isValidFormat('2028-02-29'), isTrue);
      expect(ActivityDateUtils.isValidFormat('2026-02-29'), isFalse);
      expect(ActivityDateUtils.isValidFormat('2026-02-31'), isFalse);
      expect(ActivityDateUtils.isValidFormat('2026-13-01'), isFalse);
      expect(ActivityDateUtils.isValidFormat('invalid'), isFalse);
    });

    test('Detects future dates and shifts calendar days accurately', () {
      expect(
        ActivityDateUtils.isFutureDate('2026-08-31', '2026-08-30'),
        isTrue,
      );
      expect(
        ActivityDateUtils.isFutureDate('2026-08-30', '2026-08-30'),
        isFalse,
      );
      expect(ActivityDateUtils.addDays('2026-03-01', -1), '2026-02-28');
      expect(ActivityDateUtils.addDays('2028-03-01', -1), '2028-02-29');
    });
  });
}
