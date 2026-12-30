import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../../shared/widgets/app_card.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../location/application/providers/location_notifier.dart';
import '../../../location/application/states/location_state.dart';
import '../../../location/presentation/utils/location_failure_localizer.dart';
import '../../../location/presentation/widgets/location_resume_recovery_listener.dart';
import '../../../prayer_times/application/providers/prayer_times_notifier.dart';
import '../../../prayer_times/application/providers/weekly_prayer_schedule_provider.dart';
import '../../../prayer_times/domain/entities/prayer_day.dart';
import '../../../prayer_times/domain/entities/prayer_time.dart';
import '../../../prayer_times/domain/value_objects/prayer_name.dart';
import '../../../prayer_times/presentation/providers/prayer_live_state_provider.dart';
import '../../../prayer_times/presentation/widgets/prayer_card.dart';
import '../utils/presentation_localizer.dart';
import '../widgets/prayer_error_widget.dart';
import '../widgets/prayer_header.dart';
import 'prayer_loading_screen.dart';

class PrayerHomeScreen extends ConsumerWidget {
  const PrayerHomeScreen({super.key});

  Future<void> _refreshData(
    WidgetRef ref,
  ) async {
    await ref
        .read(
          locationNotifierProvider.notifier,
        )
        .acquireDeviceLocation();
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      prayerTimesNotifierProvider,
    );

    final locationState = ref.watch(
      locationNotifierProvider,
    );

    final l10n = context.l10n;

    if ((state.isLoading ||
            locationState.status == LocationStatus.requesting) &&
        state.schedule == null) {
      return const PrayerLoadingScreen();
    }

    if (state.failure != null && state.schedule == null) {
      return LocationResumeRecoveryListener(
        shouldRetry: () => isLocationSettingsRecoveryFailure(
          ref.read(locationNotifierProvider).failure?.code,
        ),
        onRetry: () async {
          await ref
              .read(locationNotifierProvider.notifier)
              .acquireDeviceLocation();
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              l10n.prayerTitle,
            ),
          ),
          body: SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 800,
                ),
                child: PrayerErrorWidget(
                  message: LocationFailureLocalizer.message(
                    context,
                    code: state.failure!.code,
                    fallback: state.failure!.message,
                  ),
                  onRetry: () => _refreshData(
                    ref,
                  ),
                  failureCode: state.failure!.code,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final today = state.schedule?.today;
    final location = state.location;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.prayerTitle,
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.explore_outlined,
            ),
            onPressed: () => context.push(
              AppRoutes.qibla,
            ),
            tooltip: l10n.qiblaTitle,
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh,
            ),
            onPressed: () => _refreshData(
              ref,
            ),
            tooltip: l10n.prayerRefreshButton,
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 800,
            ),
            child: RefreshIndicator(
              onRefresh: () => _refreshData(
                ref,
              ),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(
                  AppSpacing.lg,
                ),
                children: [
                  if (today != null && location != null)
                    _LivePrayerHeader(
                      cityName: location.cityName,
                      subAdministrativeArea: location.administrativeArea,
                      countryName: location.countryName,
                      latitude: location.latitude,
                      longitude: location.longitude,
                      customHijriString: PresentationLocalizer.formatSmartHijri(
                        context,
                        today.hijriDateString,
                      ),
                    ),
                  const SizedBox(
                    height: AppSpacing.lg,
                  ),
                  SectionHeader(
                    title: l10n.prayerTitle,
                  ),
                  if (today != null)
                    _LivePrayerCard(
                      prayerTimes: today.prayerTimes,
                    ),
                  const SizedBox(
                    height: AppSpacing.md,
                  ),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: ListTile(
                      key: const ValueKey('prayerTasbihShortcut'),
                      leading: Icon(
                        Icons.toll_outlined,
                        color: context.colorScheme.primary,
                      ),
                      title: Text(
                        l10n.tasbihTitle,
                      ),
                      subtitle: Text(
                        l10n.tasbihShortcutDesc,
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                      ),
                      onTap: () => context.push(
                        AppRoutes.tasbih,
                      ),
                    ),
                  ),
                  if (today != null) ...[
                    const SizedBox(
                      height: AppSpacing.lg,
                    ),
                    const _WeeklyPrayerScheduleSection(),
                  ],
                  const SizedBox(
                    height: AppSpacing.lg,
                  ),
                  SectionHeader(
                    title: l10n.prayerGuideTitle,
                  ),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: ListTile(
                      leading: Icon(
                        Icons.menu_book_outlined,
                        color: context.colorScheme.primary,
                      ),
                      title: Text(
                        l10n.prayerGuideTitle,
                      ),
                      subtitle: Text(
                        l10n.prayerGuideShortcutDesc,
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                      ),
                      onTap: () => context.push(
                        AppRoutes.prayerGuide,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: AppSpacing.xxl,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LivePrayerHeader extends ConsumerWidget {
  final String? cityName;
  final String? subAdministrativeArea;
  final String? countryName;
  final double latitude;
  final double longitude;
  final String? customHijriString;

  const _LivePrayerHeader({
    required this.cityName,
    required this.subAdministrativeArea,
    required this.countryName,
    required this.latitude,
    required this.longitude,
    required this.customHijriString,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveState = ref.watch(prayerLiveStateProvider);
    final rawRemaining = liveState.timeRemaining;
    final remaining = rawRemaining.isNegative ? Duration.zero : rawRemaining;

    final timeRemainingString =
        '${remaining.inHours.toString().padLeft(2, '0')}:'
        '${(remaining.inMinutes % 60).toString().padLeft(2, '0')}:'
        '${(remaining.inSeconds % 60).toString().padLeft(2, '0')}';

    final nextPrayerTimeFormatted = liveState.nextPrayer != null
        ? DateFormat.Hm().format(liveState.nextPrayer!.time)
        : null;

    return PrayerHeader(
      cityName: cityName,
      subAdministrativeArea: subAdministrativeArea,
      countryName: countryName,
      latitude: latitude,
      longitude: longitude,
      hijriYear: null,
      hijriMonthIndex: null,
      hijriDay: null,
      customHijriString: customHijriString,
      nextPrayerNameRaw: liveState.nextPrayer?.name.name,
      nextPrayerTimeFormatted: nextPrayerTimeFormatted,
      currentPrayerNameRaw: liveState.currentPrayer?.name.name,
      timeRemaining: timeRemainingString,
    );
  }
}

class _LivePrayerCard extends ConsumerWidget {
  final List<PrayerTime> prayerTimes;

  const _LivePrayerCard({
    required this.prayerTimes,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nextPrayer = ref.watch(
      prayerLiveStateProvider.select((state) => state.nextPrayer),
    );

    return PrayerCard(
      prayerTimes: prayerTimes,
      liveState: PrayerLiveState(nextPrayer: nextPrayer),
    );
  }
}

class _WeeklyPrayerScheduleSection extends ConsumerWidget {
  const _WeeklyPrayerScheduleSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final weeklyAsync = ref.watch(weeklyPrayerScheduleProvider);

    return weeklyAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (days) {
        if (days.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: l10n.prayerWeeklyScheduleTitle,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                l10n.prayerWeeklyScheduleDesc,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < days.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _WeeklyPrayerDayTile(
                      day: days[i],
                      dayIndex: i,
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _WeeklyPrayerDayTile extends StatelessWidget {
  final PrayerDay day;
  final int dayIndex;

  const _WeeklyPrayerDayTile({
    required this.day,
    required this.dayIndex,
  });

  String _prayerLabel(BuildContext context, PrayerName name) {
    final l10n = context.l10n;
    return switch (name) {
      PrayerName.fajr => l10n.prayerFajr,
      PrayerName.sunrise => l10n.prayerSunrise,
      PrayerName.dhuhr => l10n.prayerDhuhr,
      PrayerName.asr => l10n.prayerAsr,
      PrayerName.maghrib => l10n.prayerMaghrib,
      PrayerName.isha => l10n.prayerIsha,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final locale = l10n.localeName;
    final isToday = dayIndex == 0;

    final civilDate = DateTime(
      day.targetDate.year,
      day.targetDate.month,
      day.targetDate.day,
    );
    final dateLabel = DateFormat.MMMEd(locale).format(civilDate);
    final hijriLabel = PresentationLocalizer.formatSmartHijri(
      context,
      day.hijriDateString,
    );
    final timeFormatter = DateFormat('HH:mm');

    return ExpansionTile(
      key: ValueKey('weeklyPrayerDay_$dayIndex'),
      tilePadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      childrenPadding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      title: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            dateLabel,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: isToday ? FontWeight.w700 : FontWeight.w600,
              color: isToday ? colorScheme.primary : colorScheme.onSurface,
            ),
          ),
          if (isToday)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                l10n.prayerTodayLabel,
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
      subtitle: Text(
        hijriLabel,
        style: textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final prayer in day.prayerTimes)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: AppBorderRadius.medium,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _prayerLabel(context, prayer.name),
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      timeFormatter.format(prayer.time),
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
