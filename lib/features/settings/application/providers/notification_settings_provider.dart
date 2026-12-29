import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/services/local_notification_service.dart';
import '../../../../core/services/notification_schedule_policy.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import '../../../prayer/prayer_times/domain/repositories/prayer_times_repository.dart';
import '../services/prayer_notification_scheduler.dart';
import 'language_settings_notifier.dart';

class NotificationSettingsState {
  final bool masterEnabled;
  final int prayerReminderMinutes;
  final bool dailyVerseEnabled;
  final String dailyVerseTime;
  final bool activityReminderEnabled;
  final String activityReminderTime;
  final bool isLoaded;
  final bool platformSupported;
  final bool notificationPromptDismissed;

  const NotificationSettingsState({
    this.masterEnabled = false,
    this.prayerReminderMinutes = 30,
    this.dailyVerseEnabled = false,
    this.dailyVerseTime = '20:00',
    this.activityReminderEnabled = false,
    this.activityReminderTime = '21:30',
    this.isLoaded = false,
    this.platformSupported = true,
    this.notificationPromptDismissed = false,
  });

  NotificationSettingsState copyWith({
    bool? masterEnabled,
    int? prayerReminderMinutes,
    bool? dailyVerseEnabled,
    String? dailyVerseTime,
    bool? activityReminderEnabled,
    String? activityReminderTime,
    bool? isLoaded,
    bool? platformSupported,
    bool? notificationPromptDismissed,
  }) {
    return NotificationSettingsState(
      masterEnabled: masterEnabled ?? this.masterEnabled,
      prayerReminderMinutes:
          prayerReminderMinutes ?? this.prayerReminderMinutes,
      dailyVerseEnabled: dailyVerseEnabled ?? this.dailyVerseEnabled,
      dailyVerseTime: dailyVerseTime ?? this.dailyVerseTime,
      activityReminderEnabled:
          activityReminderEnabled ?? this.activityReminderEnabled,
      activityReminderTime: activityReminderTime ?? this.activityReminderTime,
      isLoaded: isLoaded ?? this.isLoaded,
      platformSupported: platformSupported ?? this.platformSupported,
      notificationPromptDismissed:
          notificationPromptDismissed ?? this.notificationPromptDismissed,
    );
  }
}

final notificationSettingsProvider =
    NotifierProvider<NotificationSettingsNotifier, NotificationSettingsState>(
  NotificationSettingsNotifier.new,
);

class NotificationSettingsNotifier extends Notifier<NotificationSettingsState> {
  SecureStorageService get _storage => getIt<SecureStorageService>();
  LocalNotificationService get _notificationService =>
      getIt<LocalNotificationService>();
  PrayerNotificationScheduler get _prayerNotificationScheduler =>
      PrayerNotificationScheduler(
        repository: getIt<PrayerTimesRepository>(),
        notificationService: _notificationService,
      );

  // Serialize notification writes. A later language or settings
  // change will always be applied after any earlier operation.
  Future<void> _prayerScheduleTail = Future<void>.value();
  bool _disposed = false;

  @override
  NotificationSettingsState build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
    });

    // Recreate pending prayer notifications when application language
    // changes, including when a saved language preference is loaded.
    ref.listen<LanguageState>(
      languageSettingsNotifierProvider,
      (previous, next) {
        _notificationService.setChannelLanguageCode(next.locale.languageCode);
        if (previous?.locale == next.locale || !state.isLoaded) {
          return;
        }

        unawaited(
          syncPrayerSchedule(),
        );
      },
    );

    // Disable optional worship log reminders if religious progress consent is
    // withdrawn so privacy-sensitive reminders never remain active without opt-in.
    ref.listen<ReligiousProgressConsentState>(
      religiousProgressConsentProvider,
      (previous, next) {
        if (next.isLoading || next.granted) {
          return;
        }
        if (state.isLoaded && state.activityReminderEnabled) {
          unawaited(toggleActivityReminder(false));
        }
      },
    );

    Future.microtask(
      _loadSettings,
    );

    return NotificationSettingsState(
      platformSupported: _notificationService.isSupportedPlatform,
    );
  }

  Future<void> _loadSettings() async {
    try {
      final enabled = await _storage.getNotificationsEnabled();
      final reminderMinutes = await _storage.getPrayerReminderMinutes();
      final dailyVerseEnabled = await _storage.getDailyVerseEnabled();
      final dailyVerseTime = await _storage.getDailyVerseTime();
      final storedActivityReminderEnabled =
          await _storage.getActivityReminderEnabled();
      final activityReminderTime = await _storage.getActivityReminderTime();
      final notificationPromptDismissed =
          await _storage.getNotificationPromptDismissed();
      final consentState = ref.read(religiousProgressConsentProvider);
      final activityReminderEnabled =
          !consentState.isLoading && !consentState.granted
              ? false
              : storedActivityReminderEnabled;

      if (_disposed) {
        return;
      }

      if (storedActivityReminderEnabled && !activityReminderEnabled) {
        await _storage.setActivityReminderEnabled(false);
      }

      state = state.copyWith(
        masterEnabled: enabled,
        prayerReminderMinutes: reminderMinutes,
        dailyVerseEnabled: dailyVerseEnabled,
        dailyVerseTime: dailyVerseTime,
        activityReminderEnabled: activityReminderEnabled,
        activityReminderTime: activityReminderTime,
        notificationPromptDismissed: notificationPromptDismissed,
        isLoaded: true,
      );

      await _reschedulePrayerNotifications();
    } catch (_) {
      if (_disposed) {
        return;
      }

      // Never leave Settings stuck on an infinite spinner if secure storage
      // fails to initialize (e.g., corrupted keystore or insecure web context).
      state = state.copyWith(
        isLoaded: true,
      );
    }
  }

  /// Permanently dismisses the optional home-screen notification prompt.
  Future<void> dismissNotificationPrompt() async {
    await _storage.setNotificationPromptDismissed(true);

    if (_disposed) {
      return;
    }

    state = state.copyWith(
      notificationPromptDismissed: true,
    );
  }

  Future<bool> toggleMaster(
    bool enabled,
  ) async {
    if (!state.platformSupported) {
      return false;
    }

    if (enabled) {
      final granted = await _notificationService.requestPermission();

      if (!granted) {
        state = state.copyWith(
          masterEnabled: false,
        );

        await _storage.setNotificationsEnabled(false);
        await _notificationService.cancelAll();

        return false;
      }
    }

    // This write must happen for both enabling and disabling.
    await _storage.setNotificationsEnabled(enabled);

    if (enabled) {
      await _storage.setNotificationPromptDismissed(true);
    }

    state = state.copyWith(
      masterEnabled: enabled,
      notificationPromptDismissed: enabled ? true : null,
    );

    await _reschedulePrayerNotifications();

    return true;
  }

  Future<void> setReminderMinutes(
    int minutes,
  ) async {
    if (minutes < 0 ||
        minutes > NotificationSchedulePolicy.maxPrayerReminderMinutes) {
      throw ArgumentError.value(
        minutes,
        'minutes',
        'Prayer reminder must be between 0 and '
            '${NotificationSchedulePolicy.maxPrayerReminderMinutes} minutes.',
      );
    }

    await _storage.setPrayerReminderMinutes(
      minutes,
    );

    state = state.copyWith(
      prayerReminderMinutes: minutes,
    );

    await _reschedulePrayerNotifications();
  }

  Future<void> toggleDailyVerse(
    bool enabled,
  ) async {
    await _storage.setDailyVerseEnabled(
      enabled,
    );

    state = state.copyWith(
      dailyVerseEnabled: enabled,
    );

    // Daily Verse scheduling is owned by NotificationCoordinator.
  }

  Future<void> setDailyVerseTime(
    String time,
  ) async {
    if (!_isValidTime(time)) {
      throw ArgumentError.value(
        time,
        'time',
        'Time must use the HH:mm 24-hour format.',
      );
    }

    await _storage.setDailyVerseTime(
      time,
    );

    state = state.copyWith(
      dailyVerseTime: time,
    );

    // Daily Verse scheduling is owned by NotificationCoordinator.
  }

  Future<void> toggleActivityReminder(
    bool enabled,
  ) async {
    final consentState = ref.read(religiousProgressConsentProvider);
    final effectiveEnabled =
        enabled && !consentState.isLoading && !consentState.granted
            ? false
            : enabled;

    await _storage.setActivityReminderEnabled(effectiveEnabled);

    if (_disposed) {
      return;
    }

    state = state.copyWith(
      activityReminderEnabled: effectiveEnabled,
    );

    // Activity reminder scheduling is owned by NotificationCoordinator.
  }

  Future<void> setActivityReminderTime(
    String time,
  ) async {
    if (!_isValidTime(time)) {
      throw ArgumentError.value(
        time,
        'time',
        'Time must use the HH:mm 24-hour format.',
      );
    }

    await _storage.setActivityReminderTime(time);

    if (_disposed) {
      return;
    }

    state = state.copyWith(
      activityReminderTime: time,
    );

    // Activity reminder scheduling is owned by NotificationCoordinator.
  }

  /// Public synchronization entry point used by NotificationCoordinator.
  Future<void> syncPrayerSchedule() async {
    if (!state.isLoaded) {
      return;
    }

    await _reschedulePrayerNotifications();
  }

  Future<void> _reschedulePrayerNotifications() {
    final operation = _prayerScheduleTail.then<void>(
      (_) => _applyPrayerSchedule(),
    );

    // Preserve the queue after an error, while still reporting
    // that error to the original operation's caller.
    _prayerScheduleTail = operation.then<void>(
      (_) {},
      onError: (
        Object _,
        StackTrace __,
      ) {},
    );

    return operation;
  }

  Future<void> _applyPrayerSchedule() async {
    if (!state.platformSupported) {
      return;
    }

    if (!state.masterEnabled) {
      // Disabling notifications cancels every notification category,
      // including pending daily-verse notifications.
      await _notificationService.cancelAll();
      return;
    }

    final prayerState = ref.read(
      prayerTimesNotifierProvider,
    );

    if (prayerState.isLoading) {
      return;
    }

    final location = prayerState.location;

    if (location == null || prayerState.schedule == null) {
      final now = DateTime.now();

      await _notificationService.cancelPrayerNotificationsWindow(
        DateTime(now.year, now.month, now.day - 2),
        days: NotificationSchedulePolicy.prayerCleanupWindowDays + 2,
      );

      return;
    }

    final selectedLocale = ref
        .read(
          languageSettingsNotifierProvider,
        )
        .locale;

    _notificationService.setChannelLanguageCode(selectedLocale.languageCode);

    final localizations = await AppLocalizations.delegate.load(
      selectedLocale,
    );

    await _prayerNotificationScheduler.reschedule(
      location: location,
      reminderMinutes: state.prayerReminderMinutes,
      localizations: localizations,
    );
  }

  bool _isValidTime(
    String value,
  ) {
    final parts = value.split(':');

    if (parts.length != 2) {
      return false;
    }

    final hour = int.tryParse(
      parts[0],
    );

    final minute = int.tryParse(
      parts[1],
    );

    return hour != null &&
        minute != null &&
        hour >= 0 &&
        hour <= 23 &&
        minute >= 0 &&
        minute <= 59;
  }
}
