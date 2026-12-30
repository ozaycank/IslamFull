import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../menu/application/preferences_provider.dart';
import '../../../prayer/location/application/providers/location_notifier.dart';
import '../../../prayer/location/application/states/location_state.dart';
import '../../../prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import '../../../prayer/prayer_times/domain/entities/prayer_time.dart';
import '../../../prayer/prayer_times/domain/value_objects/prayer_name.dart';
import '../../../prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import '../../../prayer/shared/presentation/utils/presentation_localizer.dart';
import '../../../quran/application/providers/daily_verse_provider.dart';
import '../../../quran/application/providers/quran_bookmark_provider.dart';
import '../../../quran/application/providers/quran_progress_provider.dart';
import '../../../quran/application/providers/quran_provider.dart';
import '../../../ramadan/application/ramadan_day_provider.dart';
import '../../../ramadan/domain/ramadan_day_state.dart';
import '../../../religious_days/presentation/widgets/upcoming_religious_days_section.dart';
import '../../../qurban/application/qurban_season_provider.dart';
import '../../../qurban/domain/qurban_season_state.dart';
import '../widgets/home_onboarding_cards.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/app_logo.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ExcludeSemantics(
              child: AppLogo(size: 28),
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: Text(
                context.l10n.appTitle,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 800,
            ),
            child: ListView(
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              children: const [
                _HomeHeader(),
                HomeLocationSetupCard(),
                SizedBox(height: AppSpacing.xl),
                _NextPrayerHero(),
                SizedBox(height: AppSpacing.xl),
                _RamadanShortcut(),
                _QurbanSeasonShortcut(),
                _PrayerSummary(),
                HomeNotificationSetupCard(),
                SizedBox(height: AppSpacing.xl),
                UpcomingReligiousDaysSection(),
                SizedBox(height: AppSpacing.xl),
                _QuranContinueReading(),
                SizedBox(height: AppSpacing.xl),
                _DailyVerseCard(),
                SizedBox(height: AppSpacing.xl),
                _ShahadaCard(),
                SizedBox(height: AppSpacing.md),
                _QuranBookmarkShortcut(),
                SizedBox(height: AppSpacing.xl),
                _QuickActions(),
                SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Location and calendar information for the selected prayer location.
class _HomeHeader extends ConsumerWidget {
  const _HomeHeader();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final locationState = ref.watch(
      locationNotifierProvider,
    );

    final prayerState = ref.watch(
      prayerTimesNotifierProvider,
    );

    // Use the selected prayer location's timezone rather than the device
    // timezone so the displayed civil date stays aligned with the schedule.
    final targetDate = ref.watch(
      prayerTargetTimeProvider.select(
        (dt) => DateTime(dt.year, dt.month, dt.day),
      ),
    );

    final gregorianDate = DateFormat.yMMMMd(
      l10n.localeName,
    ).format(targetDate);

    final rawHijriDate = prayerState.schedule?.today.hijriDateString;

    final hijriDate = rawHijriDate != null
        ? PresentationLocalizer.formatSmartHijri(
            context,
            rawHijriDate,
          )
        : '...';

    final location = locationState.location;
    final locationText = location != null
        ? PresentationLocalizer.formatLocation(
            context: context,
            cityName: location.cityName,
            subAdminArea: location.administrativeArea,
            countryName: location.countryName,
            lat: location.latitude,
            lon: location.longitude,
          )
        : l10n.homeLocationUnavailable;

    final isLoading = locationState.status == LocationStatus.requesting;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.homeDailyOverview,
          style: textTheme.labelLarge?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Row(
          children: [
            Icon(
              Icons.location_on,
              color: colorScheme.primary,
              size: 20,
            ),
            const SizedBox(
              width: AppSpacing.sm,
            ),
            Expanded(
              child: Text(
                isLoading ? '...' : locationText,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: AppSpacing.md,
        ),
        Text(
          gregorianDate,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          hijriDate,
          style: textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Primary next-prayer information.
class _NextPrayerHero extends ConsumerWidget {
  const _NextPrayerHero();

  String _formatDuration(
    Duration duration,
  ) {
    final safeDuration = duration.isNegative ? Duration.zero : duration;

    final hours = safeDuration.inHours.toString().padLeft(
          2,
          '0',
        );

    final minutes = (safeDuration.inMinutes % 60).toString().padLeft(
          2,
          '0',
        );

    final seconds = (safeDuration.inSeconds % 60).toString().padLeft(
          2,
          '0',
        );

    if (safeDuration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    }

    return '$minutes:$seconds';
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final liveState = ref.watch(
      prayerLiveStateProvider,
    );

    if (liveState.nextPrayer == null) {
      return const SizedBox.shrink();
    }

    final nextPrayer = liveState.nextPrayer!;

    final remaining = liveState.timeRemaining.isNegative
        ? Duration.zero
        : liveState.timeRemaining;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          24,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ExcludeSemantics(
              child: Opacity(
                opacity: isDark ? 0.24 : 0.42,
                child: Transform.flip(
                  flipX: isRtl,
                  child: Image.asset(
                    AppAssets.prayerArchMotif,
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    excludeFromSemantics: true,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: isRtl ? Alignment.centerRight : Alignment.centerLeft,
                  end: isRtl ? Alignment.centerLeft : Alignment.centerRight,
                  colors: [
                    colorScheme.primary.withValues(alpha: 0.78),
                    colorScheme.primary.withValues(alpha: 0.18),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(
              AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.prayerNextPrayer,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimary.withValues(
                      alpha: 0.85,
                    ),
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.sm,
                ),
                LayoutBuilder(
                  builder: (
                    context,
                    constraints,
                  ) {
                    final baseFontSize = textTheme.bodyMedium?.fontSize ?? 14;

                    final scaledFontSize = MediaQuery.textScalerOf(
                      context,
                    ).scale(
                      baseFontSize,
                    );

                    final shouldStack =
                        constraints.maxWidth < 360 || scaledFontSize >= 20;

                    final prayerNameWidget = Text(
                      _getLocalizedPrayerName(
                        context,
                        nextPrayer.name,
                      ),
                      style: textTheme.displaySmall?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    );

                    final timeWidget = Text(
                      DateFormat.Hm().format(
                        nextPrayer.time,
                      ),
                      style: textTheme.headlineMedium?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    );

                    if (shouldStack) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          prayerNameWidget,
                          const SizedBox(
                            height: AppSpacing.sm,
                          ),
                          timeWidget,
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: prayerNameWidget,
                        ),
                        const SizedBox(
                          width: AppSpacing.md,
                        ),
                        timeWidget,
                      ],
                    );
                  },
                ),
                const SizedBox(
                  height: AppSpacing.lg,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.onPrimary.withValues(
                      alpha: 0.2,
                    ),
                    borderRadius: BorderRadius.circular(
                      12,
                    ),
                  ),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        color: colorScheme.onPrimary,
                        size: 18,
                      ),
                      Text(
                        l10n.homeRemaining(
                          _formatDuration(remaining),
                        ),
                        style: textTheme.labelLarge?.copyWith(
                          color: colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                if (liveState.currentPrayer != null &&
                    liveState.currentPrayer!.name != PrayerName.sunrise) ...[
                  const SizedBox(
                    height: AppSpacing.sm,
                  ),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.xs,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 7,
                        color: colorScheme.onPrimary.withValues(alpha: 0.8),
                      ),
                      Text(
                        l10n.prayerCurrentLabel(
                          _getLocalizedPrayerName(
                            context,
                            liveState.currentPrayer!.name,
                          ),
                        ),
                        key: const ValueKey('homeCurrentPrayerLabel'),
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onPrimary.withValues(alpha: 0.88),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Seasonal Ramadan entry.
///
/// It is intentionally hidden outside Ramadan so Home remains focused during
/// the rest of the year.
class _RamadanShortcut extends ConsumerWidget {
  const _RamadanShortcut();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      ramadanDayProvider,
    );

    if (!state.isRamadan) {
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final countdownLabel = switch (state.phase) {
      RamadanDayPhase.beforeImsak => l10n.ramadanUntilImsak,
      RamadanDayPhase.fasting => l10n.ramadanUntilIftar,
      RamadanDayPhase.afterIftar => l10n.ramadanUntilTomorrowImsak,
      _ => l10n.ramadanTitle,
    };

    return Column(
      children: [
        Card(
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          color: colorScheme.secondaryContainer.withValues(alpha: 0.65),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: InkWell(
            onTap: () => context.push(
              AppRoutes.ramadan,
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colorScheme.onSecondaryContainer
                          .withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.nights_stay_outlined,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.md,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.ramadanTitle,
                          style: textTheme.titleMedium?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(
                          height: AppSpacing.xs,
                        ),
                        Text(
                          countdownLabel,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSecondaryContainer.withValues(
                              alpha: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: AppSpacing.xs,
                        ),
                        Text(
                          _formatRamadanDuration(
                            state.timeRemaining,
                          ),
                          style: textTheme.titleLarge?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [
                              FontFeature.tabularFigures(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.sm,
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.xl,
        ),
      ],
    );
  }

  String _formatRamadanDuration(
    Duration duration,
  ) {
    final safeDuration = duration.isNegative ? Duration.zero : duration;

    final hours = safeDuration.inHours.toString().padLeft(2, '0');

    final minutes = (safeDuration.inMinutes % 60).toString().padLeft(2, '0');

    final seconds = (safeDuration.inSeconds % 60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';
  }
}

/// Today's prayer schedule.
///
/// On wide layouts all times remain on one row. On narrower layouts the
/// schedule wraps into two or three columns instead of overflowing.
class _PrayerSummary extends ConsumerWidget {
  const _PrayerSummary();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final prayerState = ref.watch(
      prayerTimesNotifierProvider,
    );

    final nextPrayerName = ref.watch(
      prayerLiveStateProvider.select((state) => state.nextPrayer?.name),
    );

    if (prayerState.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final prayers = prayerState.schedule?.today.prayerTimes ?? [];

    if (prayers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.prayerTitle,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: AppSpacing.md,
        ),
        Card(
          elevation: 0,
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(
              AppSpacing.md,
            ),
            child: LayoutBuilder(
              builder: (
                context,
                constraints,
              ) {
                if (constraints.maxWidth >= 680) {
                  return Row(
                    children: prayers.map(
                      (prayer) {
                        final isNext = nextPrayerName == prayer.name;

                        return Expanded(
                          child: _PrayerTimeItem(
                            prayer: prayer,
                            isNext: isNext,
                          ),
                        );
                      },
                    ).toList(),
                  );
                }

                final columns = constraints.maxWidth >= 420 ? 3 : 2;

                const spacing = AppSpacing.sm;

                final itemWidth =
                    (constraints.maxWidth - (spacing * (columns - 1))) /
                        columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: AppSpacing.md,
                  children: prayers.map(
                    (prayer) {
                      final isNext = nextPrayerName == prayer.name;

                      return SizedBox(
                        width: itemWidth,
                        child: _PrayerTimeItem(
                          prayer: prayer,
                          isNext: isNext,
                        ),
                      );
                    },
                  ).toList(),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _PrayerTimeItem extends StatelessWidget {
  final PrayerTime prayer;
  final bool isNext;

  const _PrayerTimeItem({
    required this.prayer,
    required this.isNext,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _getLocalizedPrayerName(
            context,
            prayer.name,
          ),
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: isNext ? colorScheme.primary : colorScheme.onSurfaceVariant,
            fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const SizedBox(
          height: AppSpacing.xs,
        ),
        Text(
          DateFormat.Hm().format(
            prayer.time,
          ),
          textAlign: TextAlign.center,
          style: textTheme.titleMedium?.copyWith(
            color: isNext ? colorScheme.primary : colorScheme.onSurface,
            fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

/// Quran reading position.
class _QuranContinueReading extends ConsumerWidget {
  const _QuranContinueReading();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final progressState = ref.watch(
      quranProgressNotifierProvider,
    );

    final quranState = ref.watch(
      quranNotifierProvider,
    );

    final lastRead = progressState.lastRead;

    if (lastRead == null || quranState.surahs.isEmpty) {
      return const SizedBox.shrink();
    }

    final surah = quranState.surahs.firstWhere(
      (surah) => surah.number == lastRead.surahNumber,
      orElse: () => quranState.surahs.first,
    );

    final surahName = switch (l10n.localeName.split('_').first) {
      'ar' => surah.nameArabic,
      'tr' => surah.nameTurkish,
      _ => surah.nameTransliteration,
    };

    double progressPercent = 0;

    if (surah.ayahCount > 0) {
      progressPercent = (lastRead.ayahNumber / surah.ayahCount).clamp(0.0, 1.0);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.quranContinueReading,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: AppSpacing.md,
        ),
        InkWell(
          onTap: () {
            context.push(
              '/quran/surah/${lastRead.surahNumber}',
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            padding: const EdgeInsets.all(
              AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color:
                        colorScheme.onSecondaryContainer.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(
                  width: AppSpacing.md,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        surahName,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: AppSpacing.xs,
                      ),
                      Text(
                        '${l10n.quranAyah} ${lastRead.ayahNumber} / ${surah.ayahCount}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: AppSpacing.sm,
                      ),
                      LinearProgressIndicator(
                        value: progressPercent,
                        backgroundColor:
                            colorScheme.onSecondaryContainer.withValues(
                          alpha: 0.2,
                        ),
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(
                          4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: AppSpacing.md,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: colorScheme.onSecondaryContainer,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Deterministic daily Quran verse.
class _DailyVerseCard extends ConsumerWidget {
  const _DailyVerseCard();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final showDailyVerse = ref.watch(
      showDailyVerseSettingProvider,
    );

    if (!showDailyVerse) {
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final dailyVerse = ref.watch(
      dailyVerseProvider,
    );

    if (dailyVerse == null) {
      return const SizedBox.shrink();
    }

    final isArabic = l10n.localeName.startsWith('ar');
    final surahName = isArabic
        ? dailyVerse.surah.nameArabic
        : l10n.localeName == 'tr'
            ? dailyVerse.surah.nameTurkish
            : dailyVerse.surah.nameTransliteration;

    // Arabic users already see the original Arabic Quran verse.
    // Keep a supported translation source for existing data providers.
    final languageCode = l10n.localeName == 'tr' ? 'tr' : 'en';

    final contentAsync = ref.watch(
      dailyVerseContentProvider(
        languageCode,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.dailyVerseTitle,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: AppSpacing.md,
        ),
        InkWell(
          onTap: () => context.push(
            '/quran/surah/${dailyVerse.surah.number}?ayah=${dailyVerse.ayahNumber}',
          ),
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            padding: const EdgeInsets.all(
              AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                contentAsync.when(
                  data: (content) {
                    if (content == null) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      children: [
                        Text(
                          content.arabicText,
                          style: textTheme.headlineSmall?.copyWith(
                            color: colorScheme.onSurface,
                            height: 2.0,
                          ),
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          height: AppSpacing.md,
                        ),
                        if (!isArabic)
                          Text(
                            content.translation,
                            style: textTheme.bodyMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                      ],
                    );
                  },
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(
                        AppSpacing.md,
                      ),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (
                    error,
                    stackTrace,
                  ) =>
                      Text(
                    l10n.homeDailyVerseLoadFailed,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colorScheme.error,
                    ),
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                const Divider(),
                const SizedBox(
                  height: AppSpacing.sm,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$surahName · ${dailyVerse.ayahNumber}',
                        style: textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (contentAsync.valueOrNull != null)
                      IconButton(
                        key: const ValueKey('homeCopyDailyVerseButton'),
                        icon: Icon(
                          Icons.copy_rounded,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        visualDensity: VisualDensity.compact,
                        tooltip: l10n.quranCopyAyah,
                        onPressed: () async {
                          final content = contentAsync.valueOrNull;
                          if (content == null) {
                            return;
                          }
                          final buffer =
                              StringBuffer(content.arabicText.trim());
                          if (!isArabic &&
                              content.translation.trim().isNotEmpty) {
                            buffer
                              ..writeln()
                              ..writeln()
                              ..write(content.translation.trim());
                          }
                          buffer
                            ..writeln()
                            ..writeln()
                            ..write(
                              '— $surahName (${dailyVerse.surah.number}:${dailyVerse.ayahNumber})',
                            );
                          await Clipboard.setData(
                            ClipboardData(text: buffer.toString()),
                          );
                          if (!context.mounted) {
                            return;
                          }
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(content: Text(l10n.quranAyahCopied)),
                            );
                        },
                      ),
                    Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Shahada reference card.
class _ShahadaCard extends ConsumerWidget {
  const _ShahadaCard();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xl,
        horizontal: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.secondary.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          Text(
            l10n.homeShahadaArabic,
            style: textTheme.headlineSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
              height: 1.8,
            ),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            l10n.homeShahadaTransliteration,
            style: textTheme.bodyMedium?.copyWith(
              fontStyle: FontStyle.italic,
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Shortcut to Quran bookmarks when bookmarks exist.
class _QuranBookmarkShortcut extends ConsumerWidget {
  const _QuranBookmarkShortcut();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;

    final bookmarkState = ref.watch(
      quranBookmarkNotifierProvider,
    );

    final count = bookmarkState.bookmarks.length;

    if (count == 0) {
      return const SizedBox.shrink();
    }

    return ListTile(
      onTap: () => context.push('/quran/bookmarks'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      tileColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      leading: Icon(
        Icons.bookmarks,
        color: colorScheme.primary,
      ),
      title: Text(
        l10n.quranBookmarks,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        l10n.homeSavedAyahs(count),
      ),
      trailing: const Icon(
        Icons.chevron_right,
      ),
    );
  }
}

/// Seasonal Dhul Hijjah and Eid al-Adha entry.
///
/// It is intentionally hidden outside 1–13 Dhul Hijjah so Home remains
/// focused during the rest of the year.
class _QurbanSeasonShortcut extends ConsumerWidget {
  const _QurbanSeasonShortcut();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      qurbanSeasonProvider,
    );

    if (!state.isSeasonContext) {
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    late final String seasonLabel;
    late final IconData icon;

    switch (state.phase) {
      case QurbanSeasonPhase.firstEightDays:
        seasonLabel = l10n.qurbanSeasonDhulHijjahDayTitle(
          state.dhulHijjahDay ?? 1,
        );
        icon = Icons.calendar_month_outlined;

      case QurbanSeasonPhase.arafah:
        seasonLabel = l10n.qurbanSeasonArafahTitle;
        icon = Icons.event_outlined;

      case QurbanSeasonPhase.eid:
        seasonLabel = l10n.qurbanSeasonEidDayTitle(
          state.eidDay ?? 1,
        );
        icon = Icons.mosque_outlined;

      case QurbanSeasonPhase.unavailable:
      case QurbanSeasonPhase.outsideSeason:
        return const SizedBox.shrink();
    }

    return Column(
      children: [
        Card(
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          color: colorScheme.primaryContainer.withValues(
            alpha: 0.45,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: InkWell(
            onTap: () => context.push(
              AppRoutes.qurban,
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colorScheme.onPrimaryContainer.withValues(
                        alpha: 0.08,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.md,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.qurbanTitle,
                          style: textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(
                          height: AppSpacing.xs,
                        ),
                        Text(
                          seasonLabel,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer.withValues(
                              alpha: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.sm,
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: AppSpacing.xl,
        ),
      ],
    );
  }
}

/// Frequently used application shortcuts.
class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: _QuickActionCard(
            icon: Icons.explore,
            imageAssetPath: AppAssets.kaaba,
            label: l10n.homeQibla,
            onTap: () => context.push(
              AppRoutes.qibla,
            ),
          ),
        ),
        const SizedBox(
          width: AppSpacing.md,
        ),
        Expanded(
          child: _QuickActionCard(
            icon: Icons.calculate_outlined,
            label: l10n.zakatTitle,
            onTap: () => context.push(
              AppRoutes.zakat,
            ),
          ),
        ),
        const SizedBox(
          width: AppSpacing.md,
        ),
        Expanded(
          child: _QuickActionCard(
            icon: Icons.settings,
            label: l10n.settingsTitle,
            onTap: () => context.push(
              AppRoutes.settings,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String? imageAssetPath;
  final String label;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    this.imageAssetPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.lg,
          horizontal: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
        child: Column(
          children: [
            imageAssetPath != null
                ? ClipOval(
                    child: Image.asset(
                      imageAssetPath!,
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                      errorBuilder: (_, __, ___) => Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colorScheme.primaryContainer
                              .withValues(alpha: 0.55),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          icon,
                          size: 22,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  )
                : Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          colorScheme.primaryContainer.withValues(alpha: 0.55),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      icon,
                      size: 22,
                      color: colorScheme.primary,
                    ),
                  ),
            const SizedBox(
              height: AppSpacing.sm,
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _getLocalizedPrayerName(
  BuildContext context,
  PrayerName name,
) {
  final l10n = context.l10n;

  switch (name) {
    case PrayerName.fajr:
      return l10n.prayerFajr;
    case PrayerName.sunrise:
      return l10n.prayerSunrise;
    case PrayerName.dhuhr:
      return l10n.prayerDhuhr;
    case PrayerName.asr:
      return l10n.prayerAsr;
    case PrayerName.maghrib:
      return l10n.prayerMaghrib;
    case PrayerName.isha:
      return l10n.prayerIsha;
  }
}
