import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../../core/services/local_notification_service.dart';
import '../../../../core/services/notification_schedule_policy.dart';

/// Schedules optional, user-enabled daily worship log reminders.
///
/// Disabled by default and strictly bounded so iOS stays within Apple's
/// 64-notification pending limit alongside prayer and daily verse schedules.
class ActivityReminderScheduler {
  final LocalNotificationService _notificationService;

  const ActivityReminderScheduler({
    required LocalNotificationService notificationService,
  }) : _notificationService = notificationService;

  Future<int> reschedule({
    required String notificationTime,
    required String timezoneId,
    required String title,
    required String body,
    DateTime? referenceNow,
    int? rollingWindowDays,
  }) async {
    final location = _resolveLocation(timezoneId);

    if (location == null) {
      if (kDebugMode) {
        developer.log(
          'Activity reminder scheduling skipped because timezone could not be resolved.',
          name: 'ActivityReminderScheduler',
        );
      }
      return 0;
    }

    final windowDays = rollingWindowDays ??
        NotificationSchedulePolicy.activityReminderRollingWindowDaysForPlatform(
          defaultTargetPlatform,
        );

    final today = _calendarDateForLocation(location, referenceNow);

    await _cancelRollingWindow(today);

    var scheduledCount = 0;

    for (var offset = 0; offset < windowDays; offset++) {
      final date = DateTime(today.year, today.month, today.day + offset);

      try {
        final scheduled =
            await _notificationService.scheduleActivityReminderForDate(
          date: date,
          timeString: notificationTime,
          title: title,
          body: body,
          timezoneId: timezoneId,
        );

        if (scheduled) {
          scheduledCount++;
        }
      } catch (error, stackTrace) {
        if (kDebugMode) {
          developer.log(
            'Failed to schedule Activity reminder for $date.',
            name: 'ActivityReminderScheduler',
            error: error,
            stackTrace: stackTrace,
          );
        }
      }
    }

    return scheduledCount;
  }

  Future<void> cancel({
    String? timezoneId,
    DateTime? referenceNow,
  }) async {
    final today = _resolveCancellationDate(timezoneId, referenceNow);
    await _cancelRollingWindow(today);
  }

  Future<void> _cancelRollingWindow(DateTime today) async {
    final cleanupStart = DateTime(today.year, today.month, today.day - 1);
    await _notificationService.cancelActivityReminderWindow(
      cleanupStart,
      days: NotificationSchedulePolicy.activityReminderCleanupWindowDays,
    );
  }

  DateTime _resolveCancellationDate(
    String? timezoneId,
    DateTime? referenceNow,
  ) {
    if (timezoneId != null && timezoneId.trim().isNotEmpty) {
      final location = _resolveLocation(timezoneId);
      if (location != null) {
        return _calendarDateForLocation(location, referenceNow);
      }
    }

    final now = referenceNow ?? DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime _calendarDateForLocation(
    tz.Location location,
    DateTime? referenceNow,
  ) {
    final zonedNow = referenceNow == null
        ? tz.TZDateTime.now(location)
        : tz.TZDateTime.from(referenceNow, location);
    return DateTime(zonedNow.year, zonedNow.month, zonedNow.day);
  }

  tz.Location? _resolveLocation(String timezoneId) {
    if (timezoneId.trim().isEmpty) {
      return null;
    }

    try {
      return tz.getLocation(timezoneId);
    } catch (_) {
      return null;
    }
  }
}
