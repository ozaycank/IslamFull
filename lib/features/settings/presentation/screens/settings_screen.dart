import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../prayer/location/application/providers/location_notifier.dart';
import '../../../prayer/location/application/states/location_state.dart';
import '../../../prayer/location/domain/data/offline_city_catalog.dart';
import '../../../prayer/prayer_times/application/providers/prayer_times_notifier.dart';
import '../../../prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import '../../../prayer/shared/presentation/utils/presentation_localizer.dart';
import '../../application/providers/language_settings_notifier.dart';
import '../../application/providers/notification_settings_provider.dart';
import '../../application/providers/prayer_settings_notifier.dart';
import '../widgets/city_picker_sheet.dart';
import '../widgets/selection_bottom_sheet.dart';
import '../widgets/settings_selection_tile.dart';
import '../../../prayer/location/presentation/utils/location_failure_localizer.dart';
import '../../../prayer/location/presentation/widgets/location_settings_action.dart';
import '../widgets/manual_location_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settingsTitle,
        ),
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
                _NotificationSection(),
                SizedBox(
                  height: AppSpacing.lg,
                ),
                _LocationSection(),
                SizedBox(
                  height: AppSpacing.lg,
                ),
                _PrayerCalculationSection(),
                SizedBox(
                  height: AppSpacing.lg,
                ),
                _ThemeSection(),
                SizedBox(
                  height: AppSpacing.lg,
                ),
                _LanguageSection(),
                SizedBox(
                  height: AppSpacing.xxl,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationSection extends ConsumerWidget {
  const _NotificationSection();

  static const List<int> _reminderOptions = [
    5,
    10,
    15,
    30,
    45,
    60,
  ];

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final state = ref.watch(
      notificationSettingsProvider,
    );

    final notifier = ref.read(
      notificationSettingsProvider.notifier,
    );

    if (!state.isLoaded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l10n.notificationsTitle,
          ),
          const AppCard(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.notificationsTitle,
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              SwitchListTile(
                title: Text(
                  l10n.notificationsEnabled,
                ),
                subtitle: !state.platformSupported
                    ? Text(
                        l10n.notificationsUnsupportedPlatform,
                      )
                    : null,
                value: state.platformSupported && state.masterEnabled,
                activeThumbColor: context.colorScheme.primary,
                onChanged: !state.platformSupported
                    ? null
                    : (enabled) async {
                        final success = await notifier.toggleMaster(
                          enabled,
                        );

                        if (!success && enabled && context.mounted) {
                          NotificationService.showError(
                            l10n.notificationPermissionDeniedMessage,
                          );
                        }
                      },
              ),
              if (state.masterEnabled && state.platformSupported) ...[
                const Divider(
                  height: 1,
                ),
                SettingsSelectionTile(
                  title: l10n.prayerReminders,
                  value: l10n.notificationMinutesBefore(
                    state.prayerReminderMinutes,
                  ),
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      useSafeArea: true,
                      isScrollControlled: true,
                      builder: (sheetContext) => SelectionBottomSheet(
                        title: l10n.prayerReminders,
                        items: _reminderOptions
                            .map(
                              (minutes) => SelectionItem(
                                minutes.toString(),
                                l10n.notificationMinutesBefore(
                                  minutes,
                                ),
                              ),
                            )
                            .toList(),
                        selectedId: state.prayerReminderMinutes.toString(),
                        onSelected: (id) {
                          notifier.setReminderMinutes(
                            int.parse(id),
                          );
                        },
                      ),
                    );
                  },
                ),
                const Divider(
                  height: 1,
                ),
                SwitchListTile(
                  title: Text(
                    l10n.dailyVerseEnabled,
                  ),
                  value: state.dailyVerseEnabled,
                  activeThumbColor: context.colorScheme.primary,
                  onChanged: (enabled) {
                    notifier.toggleDailyVerse(
                      enabled,
                    );
                  },
                ),
                if (state.dailyVerseEnabled) ...[
                  const Divider(
                    height: 1,
                  ),
                  SettingsSelectionTile(
                    title: l10n.dailyVerseTime,
                    value: _parseTime(
                      state.dailyVerseTime,
                    ).format(context),
                    onTap: () async {
                      final selectedTime = await showTimePicker(
                        context: context,
                        initialTime: _parseTime(
                          state.dailyVerseTime,
                        ),
                      );

                      if (selectedTime == null) {
                        return;
                      }

                      await notifier.setDailyVerseTime(
                        _serializeTime(
                          selectedTime,
                        ),
                      );
                    },
                  ),
                ],
                const Divider(
                  height: 1,
                ),
                Builder(
                  builder: (context) {
                    final consentGranted = ref.watch(
                      religiousProgressConsentProvider
                          .select((consent) => consent.granted),
                    );
                    return SwitchListTile(
                      title: Text(
                        l10n.activityReminderEnabled,
                      ),
                      subtitle: consentGranted
                          ? null
                          : Text(
                              l10n.privacyReligiousProgressTitle,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                            ),
                      value: consentGranted && state.activityReminderEnabled,
                      activeThumbColor: context.colorScheme.primary,
                      onChanged: (enabled) {
                        if (enabled && !consentGranted) {
                          context.push(AppRoutes.privacy);
                          return;
                        }
                        notifier.toggleActivityReminder(enabled);
                      },
                    );
                  },
                ),
                if (state.activityReminderEnabled &&
                    ref.watch(
                      religiousProgressConsentProvider
                          .select((consent) => consent.granted),
                    )) ...[
                  const Divider(
                    height: 1,
                  ),
                  SettingsSelectionTile(
                    title: l10n.activityReminderTime,
                    value: _parseTime(
                      state.activityReminderTime,
                    ).format(context),
                    onTap: () async {
                      final selectedTime = await showTimePicker(
                        context: context,
                        initialTime: _parseTime(
                          state.activityReminderTime,
                        ),
                      );

                      if (selectedTime == null) {
                        return;
                      }

                      await notifier.setActivityReminderTime(
                        _serializeTime(selectedTime),
                      );
                    },
                  ),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }

  TimeOfDay _parseTime(
    String value,
  ) {
    final parts = value.split(':');

    final hour = parts.isNotEmpty ? int.tryParse(parts.first) : null;

    final minute = parts.length > 1 ? int.tryParse(parts[1]) : null;

    return TimeOfDay(
      hour: hour != null && hour >= 0 && hour <= 23 ? hour : 20,
      minute: minute != null && minute >= 0 && minute <= 59 ? minute : 0,
    );
  }

  String _serializeTime(
    TimeOfDay value,
  ) {
    final hour = value.hour.toString().padLeft(2, '0');

    final minute = value.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }
}

class _LocationSection extends ConsumerWidget {
  const _LocationSection();

  Future<void> _refreshLocation(
    WidgetRef ref,
  ) async {
    await ref
        .read(
          locationNotifierProvider.notifier,
        )
        .acquireDeviceLocation();
  }

  Future<void> _showManualLocation(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final currentLocation = ref
        .read(
          locationNotifierProvider,
        )
        .location;

    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return ManualLocationSheet(
          initialLatitude: currentLocation?.latitude,
          initialLongitude: currentLocation?.longitude,
          onSave: (
            latitude,
            longitude,
          ) {
            return ref
                .read(
                  locationNotifierProvider.notifier,
                )
                .setManualCoordinates(
                  latitude,
                  longitude,
                );
          },
        );
      },
    );
  }

  Future<void> _showCityPicker(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = context.l10n;
    final languageCode = l10n.localeName.split('_').first;

    final selectedCity = await showModalBottomSheet<OfflineCityEntry>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (sheetContext) => CityPickerSheet(
        onSelect: (city) {
          return ref.read(locationNotifierProvider.notifier).setNamedLocation(
                latitude: city.latitude,
                longitude: city.longitude,
                cityName: city.localizedName(languageCode),
                administrativeArea: city.administrativeArea,
                countryName: city.localizedCountry(languageCode),
              );
        },
      ),
    );

    if (selectedCity == null || !context.mounted) {
      return;
    }

    final displayName = PresentationLocalizer.formatLocation(
      context: context,
      cityName: selectedCity.localizedName(languageCode),
      subAdminArea: selectedCity.administrativeArea,
      countryName: selectedCity.localizedCountry(languageCode),
      lat: selectedCity.latitude,
      lon: selectedCity.longitude,
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.locationSavedCityFeedback(displayName)),
        ),
      );
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;

    final locationState = ref.watch(
      locationNotifierProvider,
    );

    final textTheme = context.textTheme;

    final colorScheme = context.colorScheme;

    final location = locationState.location;

    final isLoading = locationState.status == LocationStatus.requesting;

    final locationDisplay = location != null
        ? PresentationLocalizer.formatLocation(
            context: context,
            cityName: location.cityName,
            subAdminArea: location.administrativeArea,
            countryName: location.countryName,
            lat: location.latitude,
            lon: location.longitude,
          )
        : l10n.locationUnavailable;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.locationTitle,
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(
                    width: AppSpacing.sm,
                  ),
                  Expanded(
                    child: Text(
                      locationDisplay,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(
                height: AppSpacing.xl,
              ),
              _InfoRow(
                label: l10n.timezoneLabel,
                value: location?.timezoneIdentifier ?? '-',
              ),
              const SizedBox(
                height: AppSpacing.sm,
              ),
              _InfoRow(
                label: l10n.coordinatesLabel,
                value: location != null
                    ? '${location.latitude.toStringAsFixed(4)}, '
                        '${location.longitude.toStringAsFixed(4)}'
                    : '-',
              ),
              if (kIsWeb) ...[
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.locationWebBrowserNote,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (locationState.failure != null) ...[
                const SizedBox(
                  height: AppSpacing.md,
                ),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    LocationFailureLocalizer.message(
                      context,
                      code: locationState.failure!.code,
                      fallback: locationState.failure!.message,
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ),
              ],
              if (locationState.failure != null)
                LocationSettingsAction(
                  failureCode: locationState.failure!.code,
                ),
              const SizedBox(
                height: AppSpacing.lg,
              ),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: l10n.refreshLocation,
                  icon: Icons.my_location,
                  isLoading: isLoading,
                  onPressed: () => _refreshLocation(
                    ref,
                  ),
                ),
              ),
              const SizedBox(
                height: AppSpacing.sm,
              ),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  key: const ValueKey('settingsCityPickerButton'),
                  text: l10n.cityPickerButton,
                  icon: Icons.location_city_outlined,
                  isOutlined: true,
                  onPressed: isLoading
                      ? null
                      : () => _showCityPicker(
                            context,
                            ref,
                          ),
                ),
              ),
              const SizedBox(
                height: AppSpacing.sm,
              ),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: l10n.manualLocationButton,
                  icon: Icons.edit_location_alt_outlined,
                  isOutlined: true,
                  onPressed: isLoading
                      ? null
                      : () => _showManualLocation(
                            context,
                            ref,
                          ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrayerCalculationSection extends ConsumerWidget {
  const _PrayerCalculationSection();

  void _showSheet(
    BuildContext context,
    String title,
    List<SelectionItem> items,
    String? selectedId,
    ValueChanged<String> onSelected,
  ) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (sheetContext) => SelectionBottomSheet(
        title: title,
        items: items,
        selectedId: selectedId,
        onSelected: onSelected,
      ),
    );
  }

  String _getHighLatLabel(
    HighLatitudeStrategy? strategy,
    BuildContext context,
  ) {
    final l10n = context.l10n;

    switch (strategy) {
      case HighLatitudeStrategy.angleBased:
        return l10n.angleBasedLabel;

      case HighLatitudeStrategy.oneSeventh:
        return l10n.oneSeventhLabel;

      case HighLatitudeStrategy.nightMiddle:
        return l10n.nightMiddleLabel;

      case HighLatitudeStrategy.none:
        return l10n.noneLabel;

      case null:
        return '-';
    }
  }

  Future<void> _handleSettingChange(
    BuildContext context,
    WidgetRef ref,
    Future<bool> Function() saveOperation,
  ) async {
    final success = await saveOperation();

    if (success && context.mounted) {
      await ref
          .read(
            prayerTimesNotifierProvider.notifier,
          )
          .refreshTimes();
    }
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;

    final state = ref.watch(
      prayerSettingsNotifierProvider,
    );

    final notifier = ref.read(
      prayerSettingsNotifierProvider.notifier,
    );

    final colorScheme = context.colorScheme;

    if (state.isLoading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: l10n.prayerCalculationTitle,
          ),
          const AppCard(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      );
    }

    final rawMethodId = state.selectedMethodId;

    final selectedMethodName = rawMethodId != null
        ? PresentationLocalizer.localizeCalculationMethod(
            context,
            rawMethodId,
          )
        : '-';

    final rawAsrConventionId = state.selectedAsrConventionId;

    final selectedAsrConventionName = rawAsrConventionId != null
        ? PresentationLocalizer.localizeAsrConvention(
            context,
            rawAsrConventionId,
          )
        : '-';

    final highLatItems = HighLatitudeStrategy.values
        .map(
          (strategy) => SelectionItem(
            strategy.name,
            _getHighLatLabel(
              strategy,
              context,
            ),
          ),
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.prayerCalculationTitle,
        ),
        if (state.failure != null)
          Padding(
            padding: const EdgeInsets.only(
              bottom: AppSpacing.md,
            ),
            child: Semantics(
              liveRegion: true,
              child: Text(
                l10n.settingsSaveFailed,
                style: context.textTheme.bodySmall?.copyWith(
                  color: colorScheme.error,
                ),
              ),
            ),
          ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              SettingsSelectionTile(
                title: l10n.calculationMethodLabel,
                value: selectedMethodName,
                isLoading: state.isSaving,
                onTap: () => _showSheet(
                  context,
                  l10n.calculationMethodLabel,
                  state.availableMethods
                      .map(
                        (method) => SelectionItem(
                          method.id,
                          PresentationLocalizer.localizeCalculationMethod(
                            context,
                            method.id,
                          ),
                          PresentationLocalizer.localizeCalculationDescription(
                            context,
                            method.description,
                          ),
                        ),
                      )
                      .toList(),
                  state.selectedMethodId,
                  (id) => _handleSettingChange(
                    context,
                    ref,
                    () => notifier.updateMethod(
                      id,
                    ),
                  ),
                ),
              ),
              const Divider(
                height: 1,
              ),
              SettingsSelectionTile(
                title: l10n.asrConventionLabel,
                value: selectedAsrConventionName,
                isLoading: state.isSaving,
                onTap: () => _showSheet(
                  context,
                  l10n.asrConventionLabel,
                  state.availableAsrConventions
                      .map(
                        (convention) => SelectionItem(
                          convention.id,
                          PresentationLocalizer.localizeAsrConvention(
                            context,
                            convention.id,
                          ),
                        ),
                      )
                      .toList(),
                  state.selectedAsrConventionId,
                  (id) => _handleSettingChange(
                    context,
                    ref,
                    () => notifier.updateAsrConvention(
                      id,
                    ),
                  ),
                ),
              ),
              const Divider(
                height: 1,
              ),
              SettingsSelectionTile(
                title: l10n.highLatitudeStrategyLabel,
                value: _getHighLatLabel(
                  state.selectedHighLatStrategy,
                  context,
                ),
                isLoading: state.isSaving,
                onTap: () => _showSheet(
                  context,
                  l10n.highLatitudeStrategyLabel,
                  highLatItems,
                  state.selectedHighLatStrategy?.name,
                  (id) {
                    final strategy = HighLatitudeStrategy.values.firstWhere(
                      (strategy) => strategy.name == id,
                    );

                    _handleSettingChange(
                      context,
                      ref,
                      () => notifier.updateHighLatitudeStrategy(
                        strategy,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return LayoutBuilder(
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

        final shouldStack = constraints.maxWidth < 360 || scaledFontSize >= 20;

        final labelWidget = Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        );

        final valueWidget = Text(
          value,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        );

        if (shouldStack) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              labelWidget,
              const SizedBox(
                height: AppSpacing.xs,
              ),
              valueWidget,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: labelWidget,
            ),
            const SizedBox(
              width: AppSpacing.md,
            ),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ThemeSection extends ConsumerWidget {
  const _ThemeSection();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;

    final themeMode = ref.watch(
      themeModeProvider,
    );

    final notifier = ref.read(
      themeModeProvider.notifier,
    );

    String themeLabel(
      ThemeMode mode,
    ) {
      return switch (mode) {
        ThemeMode.system => l10n.themeSystem,
        ThemeMode.light => l10n.themeLight,
        ThemeMode.dark => l10n.themeDark,
      };
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.themeTitle,
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: SettingsSelectionTile(
            title: l10n.themeTitle,
            value: themeLabel(
              themeMode,
            ),
            onTap: () {
              showModalBottomSheet<void>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                builder: (sheetContext) {
                  return SelectionBottomSheet(
                    title: l10n.themeTitle,
                    items: [
                      SelectionItem(
                        ThemeMode.light.name,
                        l10n.themeLight,
                      ),
                      SelectionItem(
                        ThemeMode.system.name,
                        l10n.themeSystem,
                      ),
                      SelectionItem(
                        ThemeMode.dark.name,
                        l10n.themeDark,
                      ),
                    ],
                    selectedId: themeMode.name,
                    onSelected: (id) async {
                      final selectedMode = switch (id) {
                        'system' => ThemeMode.system,
                        'dark' => ThemeMode.dark,
                        _ => ThemeMode.light,
                      };

                      try {
                        await notifier.setThemeMode(
                          selectedMode,
                        );
                      } catch (_) {
                        if (context.mounted) {
                          NotificationService.showError(
                            l10n.settingsSaveFailed,
                          );
                        }
                      }
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LanguageSection extends ConsumerWidget {
  const _LanguageSection();

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;

    final localeState = ref.watch(
      languageSettingsNotifierProvider,
    );

    final notifier = ref.read(
      languageSettingsNotifierProvider.notifier,
    );

    final currentLanguageLabel = switch (localeState.locale.languageCode) {
      'tr' => l10n.languageTurkish,
      'ar' => l10n.languageArabic,
      _ => l10n.languageEnglish,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.languageLabel,
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: SettingsSelectionTile(
            title: l10n.languageLabel,
            value: currentLanguageLabel,
            onTap: () {
              showModalBottomSheet<void>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                builder: (sheetContext) => SelectionBottomSheet(
                  title: l10n.languageLabel,
                  items: [
                    SelectionItem(
                      'en',
                      l10n.languageEnglish,
                    ),
                    SelectionItem(
                      'tr',
                      l10n.languageTurkish,
                    ),
                    SelectionItem(
                      'ar',
                      l10n.languageArabic,
                    ),
                  ],
                  selectedId: localeState.locale.languageCode,
                  onSelected: (id) => notifier.setLocale(
                    Locale(id),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
