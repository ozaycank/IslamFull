import 'package:flutter/material.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/activity_models.dart';
import '../../domain/activity_prayer_type.dart';

/// Pure presentation helpers for localizing Activity domain types and mapping
/// safe constant icons without dynamic IconData construction.
class ActivityPresentationUtils {
  ActivityPresentationUtils._();

  static String localizePrayerType(
    ActivityPrayerType type,
    AppLocalizations l10n,
  ) {
    switch (type) {
      case ActivityPrayerType.fajr:
        return l10n.prayerFajr;
      case ActivityPrayerType.dhuhr:
        return l10n.prayerDhuhr;
      case ActivityPrayerType.asr:
        return l10n.prayerAsr;
      case ActivityPrayerType.maghrib:
        return l10n.prayerMaghrib;
      case ActivityPrayerType.isha:
        return l10n.prayerIsha;
    }
  }

  static IconData prayerIcon(ActivityPrayerType type) {
    switch (type) {
      case ActivityPrayerType.fajr:
        return Icons.wb_twilight_rounded;
      case ActivityPrayerType.dhuhr:
        return Icons.wb_sunny_outlined;
      case ActivityPrayerType.asr:
        return Icons.light_mode_outlined;
      case ActivityPrayerType.maghrib:
        return Icons.nights_stay_outlined;
      case ActivityPrayerType.isha:
        return Icons.dark_mode_outlined;
    }
  }

  static IconData habitIconData(ActivityHabitIcon icon) {
    switch (icon) {
      case ActivityHabitIcon.sparkle:
        return Icons.auto_awesome_outlined;
      case ActivityHabitIcon.sun:
        return Icons.wb_sunny_outlined;
      case ActivityHabitIcon.moon:
        return Icons.nights_stay_outlined;
      case ActivityHabitIcon.heart:
        return Icons.favorite_outline_rounded;
      case ActivityHabitIcon.book:
        return Icons.menu_book_outlined;
      case ActivityHabitIcon.charity:
        return Icons.volunteer_activism_outlined;
    }
  }

  static String habitIconLabel(
    ActivityHabitIcon icon,
    AppLocalizations l10n,
  ) {
    switch (icon) {
      case ActivityHabitIcon.sparkle:
        return l10n.activityIconSparkle;
      case ActivityHabitIcon.sun:
        return l10n.activityIconSun;
      case ActivityHabitIcon.moon:
        return l10n.activityIconMoon;
      case ActivityHabitIcon.heart:
        return l10n.activityIconHeart;
      case ActivityHabitIcon.book:
        return l10n.activityIconBook;
      case ActivityHabitIcon.charity:
        return l10n.activityIconCharity;
    }
  }

  static String localizeFailure(
    ActivityFailure failure,
    AppLocalizations l10n,
  ) {
    switch (failure.code) {
      case 'invalidActivityDate':
        return l10n.activityErrorInvalidDate;
      case 'activityReadFailed':
        return l10n.activityErrorLoadFailed;
      case 'activityWriteFailed':
        return l10n.activityErrorSaveFailed;
      case 'activityHistoryFailed':
        return l10n.activityErrorHistoryFailed;
      default:
        return l10n.activityErrorLoadFailed;
    }
  }
}
