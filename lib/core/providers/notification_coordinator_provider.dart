import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/activity/application/services/activity_reminder_scheduler.dart';
import '../../features/prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import '../../features/quran/application/services/daily_verse_notification_content_service.dart';
import '../../features/quran/application/services/daily_verse_notification_scheduler.dart';
import '../../features/quran/domain/repositories/quran_repository.dart';
import '../../features/quran/domain/repositories/quran_translation_repository.dart';
import '../../features/settings/application/providers/language_settings_notifier.dart';
import '../../features/settings/application/providers/notification_settings_provider.dart';
import '../../l10n/generated/app_localizations.dart';
import '../di/injection_container.dart';
import '../privacy/religious_progress_consent_provider.dart';
import '../services/local_notification_service.dart';

/// Coordinates notification behavior between otherwise independent features.
///
/// Settings owns user preferences, Prayer owns calculated prayer data, Quran
/// owns verse content, Activity owns optional worship log reminders, and this
/// provider is the application-level composition point that connects them.
final notificationCoordinatorProvider = Provider<void>((ref) {
  final notificationService = getIt<LocalNotificationService>();

  final contentService = DailyVerseNotificationContentService(
    quranRepository: getIt<QuranRepository>(),
    translationRepository: getIt<QuranTranslationRepository>(),
  );

  final dailyVerseScheduler = DailyVerseNotificationScheduler(
    contentService: contentService,
    notificationService: notificationService,
  );

  final dailyVerseController = _DailyVerseSyncController(
    scheduler: dailyVerseScheduler,
    notificationService: notificationService,
  );

  final activityReminderScheduler = ActivityReminderScheduler(
    notificationService: notificationService,
  );

  final activityReminderController = _ActivityReminderSyncController(
    scheduler: activityReminderScheduler,
    notificationService: notificationService,
  );

  ref.onDispose(() {
    dailyVerseController.dispose();
    activityReminderController.dispose();
  });

  void enqueueDailyVerseSync() {
    final settings = ref.read(
      notificationSettingsProvider,
    );

    final prayerState = ref.read(
      prayerTimesNotifierProvider,
    );

    final languageCode = ref
        .read(
          languageSettingsNotifierProvider,
        )
        .locale
        .languageCode;

    notificationService.setChannelLanguageCode(languageCode);

    dailyVerseController.enqueue(
      _DailyVerseSyncRequest(
        settingsLoaded: settings.isLoaded,
        platformSupported: settings.platformSupported,
        masterEnabled: settings.masterEnabled,
        dailyVerseEnabled: settings.dailyVerseEnabled,
        dailyVerseTime: settings.dailyVerseTime,
        languageCode: languageCode,
        timezoneId: prayerState.location?.timezoneIdentifier,
      ),
    );
  }

  void enqueueActivityReminderSync() {
    final settings = ref.read(
      notificationSettingsProvider,
    );

    final prayerState = ref.read(
      prayerTimesNotifierProvider,
    );

    final consentState = ref.read(
      religiousProgressConsentProvider,
    );

    final languageCode = ref
        .read(
          languageSettingsNotifierProvider,
        )
        .locale
        .languageCode;

    notificationService.setChannelLanguageCode(languageCode);

    activityReminderController.enqueue(
      _ActivityReminderSyncRequest(
        settingsLoaded: settings.isLoaded && !consentState.isLoading,
        platformSupported: settings.platformSupported,
        masterEnabled: settings.masterEnabled,
        consentGranted: consentState.granted,
        activityReminderEnabled: settings.activityReminderEnabled,
        activityReminderTime: settings.activityReminderTime,
        languageCode: languageCode,
        timezoneId: prayerState.location?.timezoneIdentifier,
      ),
    );
  }

  ref.listen(
    notificationSettingsProvider,
    (previous, next) {
      final dailyVerseChanged = previous == null ||
          previous.isLoaded != next.isLoaded ||
          previous.platformSupported != next.platformSupported ||
          previous.masterEnabled != next.masterEnabled ||
          previous.dailyVerseEnabled != next.dailyVerseEnabled ||
          previous.dailyVerseTime != next.dailyVerseTime;

      if (dailyVerseChanged) {
        enqueueDailyVerseSync();
      }

      final activityReminderChanged = previous == null ||
          previous.isLoaded != next.isLoaded ||
          previous.platformSupported != next.platformSupported ||
          previous.masterEnabled != next.masterEnabled ||
          previous.activityReminderEnabled != next.activityReminderEnabled ||
          previous.activityReminderTime != next.activityReminderTime;

      if (activityReminderChanged) {
        enqueueActivityReminderSync();
      }
    },
    fireImmediately: true,
  );

  ref.listen(
    religiousProgressConsentProvider,
    (previous, next) {
      if (previous?.granted == next.granted &&
          previous?.isLoading == next.isLoading) {
        return;
      }

      enqueueActivityReminderSync();
    },
  );

  ref.listen(
    languageSettingsNotifierProvider,
    (previous, next) {
      if (previous?.locale == next.locale) {
        return;
      }

      notificationService.setChannelLanguageCode(next.locale.languageCode);
      enqueueDailyVerseSync();
      enqueueActivityReminderSync();
    },
  );

  ref.listen(
    prayerTimesNotifierProvider,
    (previous, next) {
      final scheduleChanged = previous?.schedule != next.schedule ||
          previous?.location != next.location ||
          previous?.isLoading != next.isLoading;

      if (scheduleChanged) {
        unawaited(
          ref
              .read(
                notificationSettingsProvider.notifier,
              )
              .syncPrayerSchedule(),
        );
      }

      final locationChanged = previous?.location != next.location;
      final scheduleDateChanged = next.schedule != null &&
          previous?.schedule?.today.targetDate !=
              next.schedule?.today.targetDate;

      if (locationChanged || scheduleDateChanged) {
        enqueueDailyVerseSync();
        enqueueActivityReminderSync();
      }
    },
  );
});

class _DailyVerseSyncRequest {
  final bool settingsLoaded;
  final bool platformSupported;
  final bool masterEnabled;
  final bool dailyVerseEnabled;
  final String dailyVerseTime;
  final String languageCode;
  final String? timezoneId;

  const _DailyVerseSyncRequest({
    required this.settingsLoaded,
    required this.platformSupported,
    required this.masterEnabled,
    required this.dailyVerseEnabled,
    required this.dailyVerseTime,
    required this.languageCode,
    required this.timezoneId,
  });
}

/// Serializes scheduling requests and keeps only the newest pending state.
///
/// This prevents language, location, and settings changes occurring close
/// together from running multiple notification rebuilds concurrently.
class _DailyVerseSyncController {
  final DailyVerseNotificationScheduler _scheduler;
  final LocalNotificationService _notificationService;

  _DailyVerseSyncRequest? _pendingRequest;
  bool _isProcessing = false;
  bool _disposed = false;

  _DailyVerseSyncController({
    required DailyVerseNotificationScheduler scheduler,
    required LocalNotificationService notificationService,
  })  : _scheduler = scheduler,
        _notificationService = notificationService;

  void dispose() {
    _disposed = true;
    _pendingRequest = null;
  }

  void enqueue(
    _DailyVerseSyncRequest request,
  ) {
    if (_disposed) {
      return;
    }

    _pendingRequest = request;

    if (!_isProcessing) {
      unawaited(
        _processQueue(),
      );
    }
  }

  Future<void> _processQueue() async {
    _isProcessing = true;

    try {
      while (!_disposed && _pendingRequest != null) {
        final request = _pendingRequest!;
        _pendingRequest = null;

        try {
          await _execute(
            request,
          );
        } catch (error, stackTrace) {
          // Application startup and preference changes must not crash merely
          // because notification preparation failed.
          if (kDebugMode) {
            developer.log(
              'Daily Verse notification synchronization failed.',
              name: 'NotificationCoordinator',
              error: error,
              stackTrace: stackTrace,
            );
          }
        }
      }
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> _execute(
    _DailyVerseSyncRequest request,
  ) async {
    if (!request.settingsLoaded || !request.platformSupported) {
      return;
    }

    if (!request.masterEnabled || !request.dailyVerseEnabled) {
      await _scheduler.cancel(
        timezoneId: request.timezoneId,
      );

      return;
    }

    final timezoneId = request.timezoneId;

    if (timezoneId == null || timezoneId.trim().isEmpty) {
      // PrayerTimesNotifier will trigger another synchronization once location
      // data becomes available.
      return;
    }

    _notificationService.setChannelLanguageCode(request.languageCode);

    final localizations = await AppLocalizations.delegate.load(
      Locale(
        request.languageCode,
      ),
    );

    await _scheduler.reschedule(
      notificationTime: request.dailyVerseTime,
      languageCode: request.languageCode,
      timezoneId: timezoneId,
      title: localizations.dailyVerseTitle,
    );
  }
}

class _ActivityReminderSyncRequest {
  final bool settingsLoaded;
  final bool platformSupported;
  final bool masterEnabled;
  final bool consentGranted;
  final bool activityReminderEnabled;
  final String activityReminderTime;
  final String languageCode;
  final String? timezoneId;

  const _ActivityReminderSyncRequest({
    required this.settingsLoaded,
    required this.platformSupported,
    required this.masterEnabled,
    required this.consentGranted,
    required this.activityReminderEnabled,
    required this.activityReminderTime,
    required this.languageCode,
    required this.timezoneId,
  });
}

class _ActivityReminderSyncController {
  final ActivityReminderScheduler _scheduler;
  final LocalNotificationService _notificationService;

  _ActivityReminderSyncRequest? _pendingRequest;
  bool _isProcessing = false;
  bool _disposed = false;

  _ActivityReminderSyncController({
    required ActivityReminderScheduler scheduler,
    required LocalNotificationService notificationService,
  })  : _scheduler = scheduler,
        _notificationService = notificationService;

  void dispose() {
    _disposed = true;
    _pendingRequest = null;
  }

  void enqueue(_ActivityReminderSyncRequest request) {
    if (_disposed) {
      return;
    }

    _pendingRequest = request;

    if (!_isProcessing) {
      unawaited(_processQueue());
    }
  }

  Future<void> _processQueue() async {
    _isProcessing = true;

    try {
      while (!_disposed && _pendingRequest != null) {
        final request = _pendingRequest!;
        _pendingRequest = null;

        try {
          await _execute(request);
        } catch (error, stackTrace) {
          if (kDebugMode) {
            developer.log(
              'Activity reminder notification synchronization failed.',
              name: 'NotificationCoordinator',
              error: error,
              stackTrace: stackTrace,
            );
          }
        }
      }
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> _execute(_ActivityReminderSyncRequest request) async {
    if (!request.settingsLoaded || !request.platformSupported) {
      return;
    }

    if (!request.masterEnabled ||
        !request.consentGranted ||
        !request.activityReminderEnabled) {
      await _scheduler.cancel(
        timezoneId: request.timezoneId,
      );
      return;
    }

    final timezoneId = request.timezoneId;

    if (timezoneId == null || timezoneId.trim().isEmpty) {
      return;
    }

    _notificationService.setChannelLanguageCode(request.languageCode);

    final localizations = await AppLocalizations.delegate.load(
      Locale(request.languageCode),
    );

    await _scheduler.reschedule(
      notificationTime: request.activityReminderTime,
      timezoneId: timezoneId,
      title: localizations.activityReminderNotificationTitle,
      body: localizations.activityReminderNotificationBody,
    );
  }
}
