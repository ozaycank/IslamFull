import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/prayer/prayer_times/domain/entities/prayer_time.dart';
import '../../features/prayer/prayer_times/domain/value_objects/prayer_name.dart';
import 'notification_schedule_policy.dart';

@lazySingleton
class LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  final StreamController<String> _notificationPayloadController =
      StreamController<String>.broadcast();

  bool _isInitialized = false;
  Future<void>? _initFuture;
  String? _initialNotificationPayload;
  String _channelLanguageCode = 'en';

  bool get isSupportedPlatform {
    if (kIsWeb) {
      return false;
    }

    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  /// Updates the language used for Android notification channel metadata.
  void setChannelLanguageCode(String languageCode) {
    final normalized = languageCode.trim().toLowerCase();
    if (normalized.startsWith('tr')) {
      _channelLanguageCode = 'tr';
    } else if (normalized.startsWith('ar')) {
      _channelLanguageCode = 'ar';
    } else {
      _channelLanguageCode = 'en';
    }
  }

  ({String name, String description}) _channelMetadata(String channelId) {
    return switch ((channelId, _channelLanguageCode)) {
      ('prayer_reminders', 'tr') => (
          name: 'Namaz Hatırlatıcıları',
          description: 'Günlük namaz vakitleri öncesi hatırlatmalar',
        ),
      ('prayer_reminders', 'ar') => (
          name: 'تذكيرات الصلاة',
          description: 'تذكيرات قبل أوقات الصلاة اليومية',
        ),
      ('prayer_reminders', _) => (
          name: 'Prayer Reminders',
          description: 'Reminders before daily prayer times',
        ),
      ('prayer_times', 'tr') => (
          name: 'Namaz Vakitleri',
          description: 'Namaz vakti girdiğinde gönderilen bildirimler',
        ),
      ('prayer_times', 'ar') => (
          name: 'أوقات الصلاة',
          description: 'إشعارات عند دخول وقت الصلاة',
        ),
      ('prayer_times', _) => (
          name: 'Prayer Times',
          description: 'Notifications when prayer times begin',
        ),
      ('daily_verse', 'tr') => (
          name: 'Günün Ayeti',
          description: 'Günlük Kur’an ayeti hatırlatmaları',
        ),
      ('daily_verse', 'ar') => (
          name: 'آية اليوم',
          description: 'تذكيرات يومية بآية من القرآن الكريم',
        ),
      ('daily_verse', _) => (
          name: 'Daily Verse',
          description: 'Daily Quran verse reminders',
        ),
      ('activity_reminders', 'tr') => (
          name: 'İbadet Kaydı Hatırlatıcıları',
          description:
              'Günlük ibadet kaydınızı güncellemek için isteğe bağlı hatırlatmalar',
        ),
      ('activity_reminders', 'ar') => (
          name: 'تذكيرات سجل العبادة',
          description: 'تذكيرات يومية اختيارية لتحديث سجل العبادة',
        ),
      _ => (
          name: 'Worship Log Reminders',
          description: 'Optional daily reminders to update your worship log',
        ),
    };
  }

  /// Emits notification payloads tapped while the application process is
  /// already running.
  Stream<String> get notificationPayloads =>
      _notificationPayloadController.stream;

  /// Returns and clears the payload that launched the application from a
  /// terminated state.
  ///
  /// The value is consumed only once to prevent duplicate navigation if the
  /// root application widget is rebuilt.
  String? takeInitialNotificationPayload() {
    final payload = _initialNotificationPayload;
    _initialNotificationPayload = null;

    return payload;
  }

  Future<void> init() {
    if (_isInitialized) {
      return Future<void>.value();
    }

    return _initFuture ??= _performInit().catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      _initFuture = null;
      Error.throwWithStackTrace(error, stackTrace);
    });
  }

  Future<void> _performInit() async {
    if (!isSupportedPlatform) {
      _isInitialized = true;
      return;
    }

    tz.initializeTimeZones();

    const androidInitializationSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosInitializationSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );

    await _plugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _handleNotificationResponse,
    );

    await _captureInitialNotificationPayload();

    _isInitialized = true;
  }

  Future<bool> requestPermission() async {
    if (!isSupportedPlatform) {
      return false;
    }

    await _ensureInitialized();

    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      final notificationPermission =
          await androidPlugin.requestNotificationsPermission();

      // Do not request separate exact-alarm access when the user
      // has denied the application notification permission.
      if (notificationPermission != true) {
        return false;
      }

      try {
        await androidPlugin.requestExactAlarmsPermission();
      } on PlatformException {
        // Exact-alarm access is independent from notification permission.
        // The scheduler already supports inexact delivery as a fallback.
      }

      return true;
    }

    final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();

    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );

      return granted ?? false;
    }

    return false;
  }

  Future<void> cancelAll() async {
    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();
    await _plugin.cancelAll();
  }

  /// Cancels the recurring daily verse IDs used by implementations before the
  /// date-specific rolling scheduler.
  Future<void> cancelLegacyDailyVerseSchedules() async {
    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    await _plugin.cancel(
      NotificationSchedulePolicy.legacyDailyVerseNotificationId,
    );

    await _plugin.cancel(
      NotificationSchedulePolicy.dailyVerseNotificationId,
    );
  }

  /// Compatibility API used by older application-level callers.
  Future<void> cancelDailyVerse() async {
    await cancelLegacyDailyVerseSchedules();
  }

  /// Cancels the date-specific Daily Verse notification for one calendar day.
  Future<void> cancelDailyVerseForDate(
    DateTime date,
  ) async {
    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    await _plugin.cancel(
      NotificationSchedulePolicy.dailyVerseNotificationIdForDate(
        date,
      ),
    );
  }

  /// Cancels a contiguous range of date-specific Daily Verse notifications.
  Future<void> cancelDailyVerseWindow(
    DateTime startDate, {
    required int days,
  }) async {
    if (days < 1) {
      throw RangeError.value(
        days,
        'days',
        'The cancellation window must contain at least one day.',
      );
    }

    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(
        startDate.year,
        startDate.month,
        startDate.day + offset,
      );

      await _plugin.cancel(
        NotificationSchedulePolicy.dailyVerseNotificationIdForDate(
          date,
        ),
      );
    }
  }

  Future<void> cancelPrayer(
    PrayerTime prayer,
  ) async {
    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    final currentId = NotificationSchedulePolicy.prayerNotificationId(
      prayer.name,
      prayer.time,
    );

    final exactTimeId = NotificationSchedulePolicy.exactPrayerNotificationId(
      prayer.name,
      prayer.time,
    );

    final legacyId = NotificationSchedulePolicy.legacyPrayerNotificationId(
      prayer.name,
      prayer.time,
    );

    await _plugin.cancel(currentId);
    await _plugin.cancel(exactTimeId);

    if (legacyId != currentId && legacyId != exactTimeId) {
      await _plugin.cancel(legacyId);
    }
  }

  /// Cancels current and legacy prayer notification IDs for a calendar window.
  ///
  /// IDs are date-based, so cancellation does not depend on the exact prayer
  /// time that was used by a previously scheduled notification.
  Future<void> cancelPrayerNotificationsWindow(
    DateTime startDate, {
    required int days,
  }) async {
    if (days < 1) {
      throw RangeError.value(
        days,
        'days',
        'The cancellation window must contain at least one day.',
      );
    }

    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(
        startDate.year,
        startDate.month,
        startDate.day + offset,
      );

      for (final prayer in PrayerName.values) {
        await _plugin.cancel(
          NotificationSchedulePolicy.prayerNotificationId(prayer, date),
        );

        await _plugin.cancel(
          NotificationSchedulePolicy.exactPrayerNotificationId(prayer, date),
        );

        await _plugin.cancel(
          NotificationSchedulePolicy.legacyPrayerNotificationId(prayer, date),
        );
      }
    }
  }

  Future<void> schedulePrayer(
    PrayerTime prayer,
    int reminderMinutes,
    String title,
    String body,
    String timezoneId,
  ) async {
    if (!isSupportedPlatform) {
      return;
    }

    if (prayer.name == PrayerName.sunrise) {
      return;
    }

    await _ensureInitialized();

    final location = _resolveLocation(
      timezoneId,
    );

    if (location == null) {
      return;
    }

    final prayerDateTime = tz.TZDateTime.from(
      prayer.time,
      location,
    );

    final reminderDateTime = NotificationSchedulePolicy.prayerReminderDateTime(
      prayerDateTime,
      reminderMinutes,
    );

    final scheduledDate = tz.TZDateTime.from(
      reminderDateTime,
      location,
    );

    final id = NotificationSchedulePolicy.prayerNotificationId(
      prayer.name,
      prayerDateTime,
    );

    final legacyId = NotificationSchedulePolicy.legacyPrayerNotificationId(
      prayer.name,
      prayerDateTime,
    );

    // Cancel only this before-prayer reminder (and its legacy ID) so an
    // independently scheduled exact-time prayer notification is preserved.
    await _plugin.cancel(id);
    if (legacyId != id) {
      await _plugin.cancel(legacyId);
    }

    final now = tz.TZDateTime.now(
      location,
    );

    if (!scheduledDate.isAfter(now)) {
      return;
    }

    final channelMeta = _channelMetadata('prayer_reminders');
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'prayer_reminders',
        channelMeta.name,
        channelDescription: channelMeta.description,
        importance: Importance.max,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );

    await _scheduleWithAndroidFallback(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      details: details,
      payload: 'prayer:${prayer.name.name}',
    );
  }

  /// Schedules a notification for the exact beginning of a prayer time.
  ///
  /// This notification is independent of the existing before-prayer reminder.
  Future<void> schedulePrayerAtTime(
    PrayerTime prayer,
    String title,
    String body,
    String timezoneId,
  ) async {
    if (!isSupportedPlatform) {
      return;
    }

    if (prayer.name == PrayerName.sunrise) {
      return;
    }

    await _ensureInitialized();

    final location = _resolveLocation(timezoneId);

    if (location == null) {
      return;
    }

    final scheduledDate = tz.TZDateTime.from(
      prayer.time,
      location,
    );

    final id = NotificationSchedulePolicy.exactPrayerNotificationId(
      prayer.name,
      scheduledDate,
    );

    // Remove a previous version of this exact-time notification.
    await _plugin.cancel(id);

    final now = tz.TZDateTime.now(location);

    // Do not schedule a prayer notification in the past.
    if (!scheduledDate.isAfter(now)) {
      return;
    }

    final channelMeta = _channelMetadata('prayer_times');
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'prayer_times',
        channelMeta.name,
        channelDescription: channelMeta.description,
        importance: Importance.max,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );

    await _scheduleWithAndroidFallback(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      details: details,
      payload: 'prayer-time:${prayer.name.name}',
    );
  }

  /// Current Phase 1 recurring Daily Verse scheduler.
  ///
  /// Kept temporarily for backwards compatibility while rolling scheduling is
  /// being migrated across the application.
  Future<void> scheduleDailyVerse(
    String timeString,
    String title,
    String body,
    String timezoneId,
  ) async {
    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    final parsedTime = _parseTime(
      timeString,
    );

    if (parsedTime == null) {
      return;
    }

    final location = _resolveLocation(
      timezoneId,
    );

    if (location == null) {
      return;
    }

    final now = tz.TZDateTime.now(
      location,
    );

    var scheduledDate = tz.TZDateTime(
      location,
      now.year,
      now.month,
      now.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    if (!scheduledDate.isAfter(now)) {
      scheduledDate = tz.TZDateTime(
        location,
        now.year,
        now.month,
        now.day + 1,
        parsedTime.hour,
        parsedTime.minute,
      );
    }

    await cancelLegacyDailyVerseSchedules();

    await _scheduleWithAndroidFallback(
      id: NotificationSchedulePolicy.dailyVerseNotificationId,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      details: _dailyVerseNotificationDetails(
        body,
      ),
      payload: 'daily-verse',
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  /// Schedules one Daily Verse notification for one specific calendar date.
  Future<bool> scheduleDailyVerseForDate({
    required DateTime date,
    required String timeString,
    required String title,
    required String body,
    required String timezoneId,
    required String payload,
  }) async {
    if (!isSupportedPlatform) {
      return false;
    }

    await _ensureInitialized();

    final parsedTime = _parseTime(
      timeString,
    );

    if (parsedTime == null) {
      return false;
    }

    final location = _resolveLocation(
      timezoneId,
    );

    if (location == null) {
      return false;
    }

    final scheduledDate = tz.TZDateTime(
      location,
      date.year,
      date.month,
      date.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    final now = tz.TZDateTime.now(
      location,
    );

    if (!scheduledDate.isAfter(now)) {
      return false;
    }

    final id = NotificationSchedulePolicy.dailyVerseNotificationIdForDate(
      date,
    );

    await _plugin.cancel(
      id,
    );

    await _scheduleWithAndroidFallback(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      details: _dailyVerseNotificationDetails(
        body,
      ),
      payload: payload,
    );

    return true;
  }

  NotificationDetails _dailyVerseNotificationDetails(
    String body,
  ) {
    final channelMeta = _channelMetadata('daily_verse');
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_verse',
        channelMeta.name,
        channelDescription: channelMeta.description,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        styleInformation: BigTextStyleInformation(
          body,
        ),
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  /// Cancels a contiguous range of date-specific Activity Log reminders.
  Future<void> cancelActivityReminderWindow(
    DateTime startDate, {
    required int days,
  }) async {
    if (days < 1) {
      throw RangeError.value(
        days,
        'days',
        'The cancellation window must contain at least one day.',
      );
    }

    if (!isSupportedPlatform) {
      return;
    }

    await _ensureInitialized();

    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(
        startDate.year,
        startDate.month,
        startDate.day + offset,
      );

      await _plugin.cancel(
        NotificationSchedulePolicy.activityReminderNotificationIdForDate(
          date,
        ),
      );
    }
  }

  /// Schedules one optional Activity Log reminder for one specific calendar date.
  Future<bool> scheduleActivityReminderForDate({
    required DateTime date,
    required String timeString,
    required String title,
    required String body,
    required String timezoneId,
  }) async {
    if (!isSupportedPlatform) {
      return false;
    }

    await _ensureInitialized();

    final parsedTime = _parseTime(
      timeString,
    );

    if (parsedTime == null) {
      return false;
    }

    final location = _resolveLocation(
      timezoneId,
    );

    if (location == null) {
      return false;
    }

    final scheduledDate = tz.TZDateTime(
      location,
      date.year,
      date.month,
      date.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    final now = tz.TZDateTime.now(
      location,
    );

    if (!scheduledDate.isAfter(now)) {
      return false;
    }

    final id = NotificationSchedulePolicy.activityReminderNotificationIdForDate(
      date,
    );

    await _plugin.cancel(id);

    await _scheduleWithAndroidFallback(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      details: _activityReminderNotificationDetails(body),
      payload: 'activity-log',
    );

    return true;
  }

  NotificationDetails _activityReminderNotificationDetails(
    String body,
  ) {
    final channelMeta = _channelMetadata('activity_reminders');
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'activity_reminders',
        channelMeta.name,
        channelDescription: channelMeta.description,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        styleInformation: BigTextStyleInformation(body),
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  void _handleNotificationResponse(
    NotificationResponse response,
  ) {
    final payload = response.payload?.trim();

    if (payload == null || payload.isEmpty) {
      return;
    }

    _notificationPayloadController.add(
      payload,
    );
  }

  Future<void> _captureInitialNotificationPayload() async {
    try {
      final launchDetails = await _plugin.getNotificationAppLaunchDetails();

      if (!(launchDetails?.didNotificationLaunchApp ?? false)) {
        return;
      }

      final payload = launchDetails?.notificationResponse?.payload?.trim();

      if (payload == null || payload.isEmpty) {
        return;
      }

      _initialNotificationPayload = payload;
    } on PlatformException {
      // Notification launch details are an enhancement. A platform failure
      // must never prevent normal application startup.
    }
  }

  Future<void> _scheduleWithAndroidFallback({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails details,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    try {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        details,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: matchDateTimeComponents,
      );
    } on PlatformException {
      if (defaultTargetPlatform != TargetPlatform.android) {
        rethrow;
      }

      await _plugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        details,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: matchDateTimeComponents,
      );
    }
  }

  tz.Location? _resolveLocation(
    String timezoneId,
  ) {
    if (timezoneId.trim().isEmpty) {
      return null;
    }

    try {
      return tz.getLocation(
        timezoneId,
      );
    } catch (_) {
      return null;
    }
  }

  ({int hour, int minute})? _parseTime(
    String value,
  ) {
    final parts = value.split(':');

    if (parts.length != 2) {
      return null;
    }

    final hour = int.tryParse(
      parts[0],
    );

    final minute = int.tryParse(
      parts[1],
    );

    if (hour == null ||
        minute == null ||
        hour < 0 ||
        hour > 23 ||
        minute < 0 ||
        minute > 59) {
      return null;
    }

    return (
      hour: hour,
      minute: minute,
    );
  }

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await init();
    }
  }
}
