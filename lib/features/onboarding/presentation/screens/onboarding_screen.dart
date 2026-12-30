import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_logo.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../prayer/location/application/providers/location_notifier.dart';
import '../../../prayer/location/application/states/location_state.dart';
import '../../../prayer/location/domain/data/offline_city_catalog.dart';
import '../../../prayer/location/presentation/utils/location_failure_localizer.dart';
import '../../../prayer/shared/presentation/utils/presentation_localizer.dart';
import '../../../settings/application/providers/language_settings_notifier.dart';
import '../../../settings/application/providers/notification_settings_provider.dart';
import '../../../settings/presentation/widgets/city_picker_sheet.dart';
import '../../../settings/presentation/widgets/manual_location_sheet.dart';
import '../../application/onboarding_coordinator.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _totalSteps = 4;

  final PageController _pageController = PageController();
  int _currentStep = 0;
  bool _isFinishing = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    if (_isFinishing) {
      return;
    }

    setState(() {
      _isFinishing = true;
    });

    await OnboardingCoordinator.markCompleted();

    if (!mounted) {
      return;
    }

    context.go(AppRoutes.home);
  }

  void _goToStep(int step) {
    if (step < 0 || step >= _totalSteps) {
      return;
    }

    setState(() {
      _currentStep = step;
    });

    if (_pageController.hasClients) {
      _pageController.animateToPage(
        step,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    }
  }

  String _localizePresetCity(BuildContext context, String id) {
    final l10n = context.l10n;
    return switch (id) {
      'istanbul' => l10n.onboardingCityIstanbul,
      'ankara' => l10n.onboardingCityAnkara,
      'izmir' => l10n.onboardingCityIzmir,
      'makkah' => l10n.onboardingCityMakkah,
      'madinah' => l10n.onboardingCityMadinah,
      'london' => l10n.onboardingCityLondon,
      _ => id,
    };
  }

  Future<void> _showManualLocationSheet() async {
    final currentLocation = ref.read(locationNotifierProvider).location;

    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (sheetContext) => ManualLocationSheet(
        initialLatitude: currentLocation?.latitude,
        initialLongitude: currentLocation?.longitude,
        onSave: (latitude, longitude) {
          return ref
              .read(locationNotifierProvider.notifier)
              .setManualCoordinates(latitude, longitude);
        },
      ),
    );
  }

  Future<void> _showCityPickerSheet() async {
    final languageCode = context.l10n.localeName.split('_').first;
    await showModalBottomSheet<OfflineCityEntry>(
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
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final progress = (_currentStep + 1) / _totalSteps;
    final isLastStep = _currentStep == _totalSteps - 1;

    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.onboardingStepProgress(
                                _currentStep + 1,
                                _totalSteps,
                              ),
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          TextButton(
                            key: const ValueKey('onboardingSkipButton'),
                            onPressed: _isFinishing ? null : _finishOnboarding,
                            child: Text(l10n.onboardingSkip),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentStep = index;
                      });
                    },
                    children: [
                      _buildWelcomeStep(context),
                      _buildLocationStep(context),
                      _buildPrivacyStep(context),
                      _buildNotificationsStep(context),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    AppSpacing.lg,
                  ),
                  child: Row(
                    children: [
                      if (_currentStep > 0) ...[
                        Flexible(
                          child: OutlinedButton(
                            key: const ValueKey('onboardingBackButton'),
                            onPressed: _isFinishing
                                ? null
                                : () => _goToStep(_currentStep - 1),
                            child: Text(
                              l10n.onboardingBack,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                      ],
                      Expanded(
                        flex: 2,
                        child: PrimaryButton(
                          key: ValueKey(
                            isLastStep
                                ? 'onboardingStartButton'
                                : 'onboardingNextButton',
                          ),
                          text: isLastStep
                              ? l10n.onboardingStart
                              : l10n.onboardingNext,
                          isLoading: _isFinishing,
                          onPressed: isLastStep
                              ? _finishOnboarding
                              : () => _goToStep(_currentStep + 1),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeStep(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final currentLocale = ref.watch(languageSettingsNotifierProvider).locale;
    final languageNotifier = ref.read(
      languageSettingsNotifierProvider.notifier,
    );

    final languages = <(String code, String label)>[
      ('tr', l10n.languageTurkish),
      ('en', l10n.languageEnglish),
      ('ar', l10n.languageArabic),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.md),
          const Center(child: AppLogo(size: 84)),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.onboardingWelcomeTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.onboardingWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.onboardingLanguagePrompt,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final entry in languages) ...[
            _SelectableLanguageCard(
              key: ValueKey('onboardingLanguage_${entry.$1}'),
              label: entry.$2,
              selected: currentLocale.languageCode == entry.$1,
              onTap: () => languageNotifier.setLocale(Locale(entry.$1)),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }

  Widget _buildLocationStep(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final locationState = ref.watch(locationNotifierProvider);
    final locationNotifier = ref.read(locationNotifierProvider.notifier);

    final location = locationState.location;
    final isRequesting = locationState.status == LocationStatus.requesting;

    final formattedLocation = location == null
        ? null
        : PresentationLocalizer.formatLocation(
            context: context,
            cityName: location.cityName,
            subAdminArea: location.administrativeArea,
            countryName: location.countryName,
            lat: location.latitude,
            lon: location.longitude,
          );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: AppBorderRadius.large,
              ),
              child: Icon(
                Icons.location_on_outlined,
                color: colorScheme.onPrimaryContainer,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.onboardingLocationTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.onboardingLocationDesc,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (formattedLocation != null) ...[
            AppCard(
              backgroundColor:
                  colorScheme.primaryContainer.withValues(alpha: 0.45),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.onboardingLocationSelected(formattedLocation),
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          if (locationState.failure != null) ...[
            Text(
              LocationFailureLocalizer.message(
                context,
                code: locationState.failure!.code,
                fallback: locationState.failure!.message,
              ),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          PrimaryButton(
            key: const ValueKey('onboardingGpsButton'),
            text: l10n.onboardingUseDeviceLocation,
            icon: Icons.my_location,
            isLoading: isRequesting,
            onPressed: locationNotifier.acquireDeviceLocation,
          ),
          const SizedBox(height: AppSpacing.sm),
          PrimaryButton(
            key: const ValueKey('onboardingCityPickerButton'),
            text: l10n.cityPickerButton,
            icon: Icons.location_city_outlined,
            isOutlined: true,
            onPressed: isRequesting ? null : _showCityPickerSheet,
          ),
          const SizedBox(height: AppSpacing.sm),
          PrimaryButton(
            key: const ValueKey('onboardingManualLocationButton'),
            text: l10n.manualLocationButton,
            icon: Icons.edit_location_alt_outlined,
            isOutlined: true,
            onPressed: isRequesting ? null : _showManualLocationSheet,
          ),
          if (kIsWeb) ...[
            const SizedBox(height: AppSpacing.md),
            AppCard(
              backgroundColor:
                  colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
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
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.onboardingQuickCitiesLabel,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final city in kOnboardingPresetCities)
                ActionChip(
                  key: ValueKey('onboardingCity_${city.id}'),
                  avatar: const Icon(Icons.location_city_outlined, size: 18),
                  label: Text(_localizePresetCity(context, city.id)),
                  onPressed: isRequesting
                      ? null
                      : () {
                          final languageCode =
                              l10n.localeName.split('_').first;
                          locationNotifier.setNamedLocation(
                            latitude: city.latitude,
                            longitude: city.longitude,
                            cityName: _localizePresetCity(context, city.id),
                            countryName: city.localizedCountry(languageCode),
                          );
                        },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyStep(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final consentState = ref.watch(religiousProgressConsentProvider);
    final consentNotifier = ref.read(
      religiousProgressConsentProvider.notifier,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: AppBorderRadius.large,
              ),
              child: Icon(
                Icons.shield_outlined,
                color: colorScheme.onPrimaryContainer,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.onboardingPrivacyTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.onboardingPrivacyDesc,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            backgroundColor: consentState.granted
                ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (consentState.granted)
                  Row(
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.onboardingPrivacyAllowed,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  PrimaryButton(
                    key: const ValueKey('onboardingPrivacyAllowButton'),
                    text: l10n.onboardingPrivacyAllow,
                    icon: Icons.lock_outline,
                    isLoading: consentState.isUpdating,
                    onPressed: consentNotifier.grant,
                  ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.onboardingPrivacySkipNote,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsStep(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final notificationState = ref.watch(notificationSettingsProvider);
    final notificationNotifier = ref.read(
      notificationSettingsProvider.notifier,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: AppBorderRadius.large,
              ),
              child: Icon(
                Icons.notifications_active_outlined,
                color: colorScheme.onPrimaryContainer,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.onboardingNotificationsTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.onboardingNotificationsDesc,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            backgroundColor: notificationState.masterEnabled
                ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                : null,
            child: !notificationState.platformSupported
                ? Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.notificationsUnsupportedPlatform,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  )
                : notificationState.masterEnabled
                    ? Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.onboardingNotificationsEnabled,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      )
                    : PrimaryButton(
                        key: const ValueKey(
                          'onboardingEnableNotificationsButton',
                        ),
                        text: l10n.onboardingEnableNotifications,
                        icon: Icons.notifications_outlined,
                        onPressed: () async {
                          final enabled =
                              await notificationNotifier.toggleMaster(true);
                          if (!enabled && context.mounted) {
                            NotificationService.showError(
                              l10n.notificationPermissionDeniedMessage,
                            );
                          }
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _SelectableLanguageCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SelectableLanguageCard({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      onTap: onTap,
      backgroundColor:
          selected ? colorScheme.primaryContainer.withValues(alpha: 0.5) : null,
      child: Row(
        children: [
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              label,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
