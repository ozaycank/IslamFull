import 'package:flutter/foundation.dart';

import '../../features/prayer/prayer_times/domain/value_objects/prayer_name.dart';

/// Defines deterministic scheduling rules for local notifications.
///
/// Keeping notification ID generation and scheduling calculations outside of
/// platform code makes the behavior testable without Flutter platform channels.
final class NotificationSchedulePolicy {
  NotificationSchedulePolicy._();

  /// ID used by the original daily verse implementation before Phase 1.
  ///
  /// This value is kept only so stale notifications created by older app
  /// versions can be cancelled during migration.
  static const int legacyDailyVerseNotificationId = 9999;

  /// ID used by the Phase 1 recurring daily verse notification.
  ///
  /// This must remain stable until the rolling date-specific notification
  /// scheduler has fully replaced the recurring implementation.
  static const int dailyVerseNotificationId = 999900001;

  /// First ID reserved for date-specific daily verse notifications.
  static const int _dailyVerseDateIdBase = 1000000000;

  /// First ID reserved for exact prayer-time notifications.
  ///
  /// This range is separate from the existing prayer reminder IDs and
  /// date-specific daily verse IDs.
  static const int _exactPrayerNotificationIdBase = 1100000000;

  /// First ID reserved for optional date-specific activity log reminders.
  ///
  /// Disjoint from prayer (~202M), daily verse (1,000M+), and exact prayer
  /// (1,100M+202M = 1,302M+) ranges while staying within signed 32-bit ints.
  static const int _activityReminderNotificationIdBase = 1200000000;

  /// Maximum prayer reminder offset currently supported by the application.
  static const int maxPrayerReminderMinutes = 180;

  /// Number of calendar days kept in the future prayer reminder window on
  /// Android and other platforms without the iOS 64-notification ceiling.
  static const int prayerRollingWindowDays = 7;

  /// Number of calendar days kept on iOS so 5 days x 10 prayer notifications
  /// (50), 7 daily verse notifications (57), and up to 5 optional activity
  /// reminders (62 total) stay safely below the iOS UNUserNotificationCenter
  /// limit of 64 pending local notifications.
  static const int iosPrayerRollingWindowDays = 5;

  /// Number of calendar days kept for optional activity log reminders on
  /// Android and other non-iOS platforms.
  static const int activityReminderRollingWindowDays = 7;

  /// Number of calendar days kept for optional activity log reminders on iOS.
  static const int iosActivityReminderRollingWindowDays = 5;

  /// Includes yesterday and one extra future day to remove stale schedules.
  static const int prayerCleanupWindowDays = prayerRollingWindowDays + 2;

  /// Includes yesterday and one extra future day to clear stale activity reminders.
  static const int activityReminderCleanupWindowDays =
      activityReminderRollingWindowDays + 2;

  /// Returns the platform-appropriate prayer notification rolling window.
  static int prayerRollingWindowDaysForPlatform(TargetPlatform platform) {
    if (platform == TargetPlatform.iOS) {
      return iosPrayerRollingWindowDays;
    }

    return prayerRollingWindowDays;
  }

  /// Returns the platform-appropriate activity reminder rolling window.
  static int activityReminderRollingWindowDaysForPlatform(
    TargetPlatform platform,
  ) {
    if (platform == TargetPlatform.iOS) {
      return iosActivityReminderRollingWindowDays;
    }

    return activityReminderRollingWindowDays;
  }

  /// Creates a deterministic ID for a prayer reminder scheduled before prayer.
  static int prayerNotificationId(
    PrayerName name,
    DateTime prayerTime,
  ) {
    final dateKey = _dateKey(prayerTime);

    return (dateKey * 10) + name.index;
  }

  /// Creates a deterministic ID for a notification at the exact prayer time.
  ///
  /// This ID is independent of the ID used for the before-prayer reminder,
  /// allowing both notifications to be scheduled for the same prayer.
  static int exactPrayerNotificationId(
    PrayerName name,
    DateTime prayerTime,
  ) {
    final dateKey = _dateKey(prayerTime);

    return _exactPrayerNotificationIdBase + (dateKey * 10) + name.index;
  }

  /// Returns the ID format used by the legacy prayer implementation.
  ///
  /// Kept temporarily so notifications created by previous versions can
  /// be removed safely.
  static int legacyPrayerNotificationId(
    PrayerName name,
    DateTime prayerTime,
  ) {
    return _dateKey(prayerTime) + name.index;
  }

  /// Creates a stable notification ID for the daily verse of [date].
  ///
  /// Time-of-day is intentionally ignored. Every calendar date receives one
  /// deterministic ID, allowing multiple future daily verse notifications to
  /// coexist in a rolling schedule.
  static int dailyVerseNotificationIdForDate(
    DateTime date,
  ) {
    return _dailyVerseDateIdBase + _dateKey(date);
  }

  /// Creates a stable notification ID for the optional activity log reminder
  /// scheduled on [date].
  static int activityReminderNotificationIdForDate(
    DateTime date,
  ) {
    return _activityReminderNotificationIdBase + _dateKey(date);
  }

  /// Calculates when a prayer reminder must be displayed.
  ///
  /// The same rule applies to every prayer, including Fajr.
  static DateTime prayerReminderDateTime(
    DateTime prayerTime,
    int reminderMinutes,
  ) {
    if (reminderMinutes < 0 || reminderMinutes > maxPrayerReminderMinutes) {
      throw RangeError.range(
        reminderMinutes,
        0,
        maxPrayerReminderMinutes,
        'reminderMinutes',
      );
    }

    return prayerTime.subtract(
      Duration(minutes: reminderMinutes),
    );
  }

  static int _dateKey(DateTime dateTime) {
    return (dateTime.year * 10000) + (dateTime.month * 100) + dateTime.day;
  }
}
