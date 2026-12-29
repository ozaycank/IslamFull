import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../../shared/widgets/app_card.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../location/application/providers/location_notifier.dart';
import '../../../location/application/states/location_state.dart';
import '../../../location/presentation/utils/location_failure_localizer.dart';
import '../../../location/presentation/widgets/location_resume_recovery_listener.dart';
import '../../../prayer_times/application/providers/prayer_times_notifier.dart';
import '../../../prayer_times/domain/entities/prayer_time.dart';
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
