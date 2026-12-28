import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../prayer/shared/presentation/utils/presentation_localizer.dart';
import '../../domain/entities/religious_day_event.dart';
import '../../domain/services/upcoming_religious_days_resolver.dart';

/// Locale-aware formatting helpers for religious day categories, titles,
/// Gregorian/Hijri dates, and day-based countdown labels.
class ReligiousDaysLocalizer {
  ReligiousDaysLocalizer._();

  static String categoryLabel(BuildContext context, ReligiousDayType type) {
    final l10n = context.l10n;
    switch (type) {
      case ReligiousDayType.kandil:
        return l10n.religiousDaysCategoryKandil;
      case ReligiousDayType.bayram:
        return l10n.religiousDaysCategoryBayram;
      case ReligiousDayType.religiousDay:
        return l10n.religiousDaysCategoryReligiousDay;
    }
  }

  static String eventTitle(BuildContext context, String titleKey) {
    final l10n = context.l10n;
    switch (titleKey) {
      case 'miracKandili':
        return l10n.religiousDayMiracKandili;
      case 'beratKandili':
        return l10n.religiousDayBeratKandili;
      case 'ramazanBaslangici':
        return l10n.religiousDayRamazanBaslangici;
      case 'kadirGecesi':
        return l10n.religiousDayKadirGecesi;
      case 'ramazanBayramiArefesi':
        return l10n.religiousDayRamazanBayramiArefesi;
      case 'ramazanBayrami':
        return l10n.religiousDayRamazanBayrami;
      case 'kurbanBayramiArefesi':
        return l10n.religiousDayKurbanBayramiArefesi;
      case 'kurbanBayrami':
        return l10n.religiousDayKurbanBayrami;
      case 'hicriYilbasi':
        return l10n.religiousDayHicriYilbasi;
      case 'asureGunu':
        return l10n.religiousDayAsureGunu;
      case 'mevlidKandili':
        return l10n.religiousDayMevlidKandili;
      case 'ucAylarinBaslangici':
        return l10n.religiousDayUcAylarinBaslangici;
      case 'regaibKandili':
        return l10n.religiousDayRegaibKandili;
      default:
        return titleKey;
    }
  }

  static String countdownLabel(
    BuildContext context,
    UpcomingReligiousDay item,
  ) {
    final l10n = context.l10n;
    switch (item.countdownKind) {
      case ReligiousDayCountdownKind.today:
        return l10n.religiousDaysCountdownToday;
      case ReligiousDayCountdownKind.tonight:
        return l10n.religiousDaysCountdownTonight;
      case ReligiousDayCountdownKind.tomorrow:
        return l10n.religiousDaysCountdownTomorrow;
      case ReligiousDayCountdownKind.inDays:
        return l10n.religiousDaysCountdownInDays(item.daysRemaining);
      case ReligiousDayCountdownKind.ongoingBayram:
        return l10n.religiousDaysBayramOngoing(item.currentBayramDay ?? 1);
    }
  }

  /// Formats the Gregorian date while preserving Diyanet's dual-date night
  /// convention (e.g. `11/12 Ocak 2028 · Salı akşamı`) and multi-day Eid spans.
  static String formatGregorianDate(
    BuildContext context,
    ReligiousDayEvent event,
  ) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final start = event.startDate;
    final end = event.endDate;
    final startWeekday = DateFormat.EEEE(locale).format(start);

    if (event.isDualNightDate) {
      final eveningNote = l10n.religiousDaysEveningStart(startWeekday);
      if (start.year == end.year && start.month == end.month) {
        final monthYear = DateFormat.yMMMM(locale).format(start);
        return '${start.day}/${end.day} $monthYear · $eveningNote';
      }
      final startPart = DateFormat.MMMMd(locale).format(start);
      final endPart = DateFormat.yMMMMd(locale).format(end);
      return '$startPart / $endPart · $eveningNote';
    }

    if (event.isNightEvent) {
      final fullDate = DateFormat.yMMMMd(locale).format(start);
      final eveningNote = l10n.religiousDaysEveningStart(startWeekday);
      return '$fullDate · $eveningNote';
    }

    if (event.isMultiDay) {
      if (start.year == end.year && start.month == end.month) {
        final monthYear = DateFormat.yMMMM(locale).format(start);
        return '${start.day}–${end.day} $monthYear';
      }
      final startPart = DateFormat.MMMMd(locale).format(start);
      final endPart = DateFormat.yMMMMd(locale).format(end);
      return '$startPart – $endPart';
    }

    final fullDate = DateFormat.yMMMMd(locale).format(start);
    return '$fullDate · $startWeekday';
  }

  /// Localizes the official Diyanet Hijri date string across TR, EN, and AR
  /// while keeping day spans (`14/15`, `1-3`) intact.
  static String? formatHijriDate(BuildContext context, String? rawHijri) {
    if (rawHijri == null || rawHijri.trim().isEmpty) {
      return null;
    }

    final trimmed = rawHijri.trim();
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length < 3) {
      return trimmed;
    }

    final dayPart = parts.first.replaceAll('-', '–');
    final yearPart = parts.last;
    final rawMonth = parts.sublist(1, parts.length - 1).join(' ').toLowerCase();

    final monthIndex = _hijriMonthIndex(rawMonth);
    if (monthIndex == null) {
      return trimmed;
    }

    final localizedMonth = PresentationLocalizer.localizeHijriMonth(
      context,
      monthIndex,
    );
    return '$dayPart $localizedMonth $yearPart';
  }

  static int? _hijriMonthIndex(String rawMonth) {
    final normalized = rawMonth
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('û', 'u')
        .replaceAll('ı', 'i')
        .replaceAll('İ', 'i')
        .toLowerCase();

    if (normalized.contains('muharrem') || normalized.contains('muharram')) {
      return 1;
    }
    if (normalized.contains('safer') || normalized.contains('safar')) {
      return 2;
    }
    if (normalized.contains('rebiülevvel') ||
        normalized.contains('rebiulevvel') ||
        normalized.contains('r.evvel') ||
        (normalized.contains('rabi') && normalized.contains('awwal'))) {
      return 3;
    }
    if (normalized.contains('rebiülahir') ||
        normalized.contains('rebiulahir') ||
        normalized.contains('r.ahir') ||
        (normalized.contains('rabi') && normalized.contains('thani'))) {
      return 4;
    }
    if (normalized.contains('cemaziyelevvel') ||
        normalized.contains('c.evvel') ||
        (normalized.contains('jumada') && normalized.contains('awwal'))) {
      return 5;
    }
    if (normalized.contains('cemaziyelahir') ||
        normalized.contains('c.ahir') ||
        (normalized.contains('jumada') && normalized.contains('thani'))) {
      return 6;
    }
    if (normalized.contains('receb') ||
        normalized.contains('recep') ||
        normalized.contains('rajab')) {
      return 7;
    }
    if (normalized.contains('şevval') ||
        normalized.contains('sevval') ||
        normalized.contains('shawwal')) {
      return 10;
    }
    if (normalized.contains('şaban') ||
        normalized.contains('saban') ||
        normalized.contains('sha')) {
      return 8;
    }
    if (normalized.contains('ramazan') || normalized.contains('ramadan')) {
      return 9;
    }
    if (normalized.contains('zilkade') ||
        (normalized.contains('dhu') && normalized.contains('qi'))) {
      return 11;
    }
    if (normalized.contains('zilhicce') ||
        (normalized.contains('dhu') && normalized.contains('hijjah'))) {
      return 12;
    }
    return null;
  }
}
