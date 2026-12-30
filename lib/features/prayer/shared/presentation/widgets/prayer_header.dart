import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../shared/design_system/tokens/app_spacing.dart';
import '../utils/presentation_localizer.dart';

class PrayerHeader extends StatelessWidget {
  final String? cityName;
  final String? countryName;
  final String? subAdministrativeArea;
  final double? latitude;
  final double? longitude;
  final int? hijriMonthIndex;
  final int? hijriDay;
  final int? hijriYear;
  final String? customHijriString;
  final String? nextPrayerNameRaw;
  final String? nextPrayerTimeFormatted;
  final String? currentPrayerNameRaw;
  final String timeRemaining;

  const PrayerHeader({
    super.key,
    this.cityName,
    this.countryName,
    this.subAdministrativeArea,
    this.latitude,
    this.longitude,
    this.hijriMonthIndex,
    this.hijriDay,
    this.hijriYear,
    this.customHijriString,
    this.nextPrayerNameRaw,
    this.nextPrayerTimeFormatted,
    this.currentPrayerNameRaw,
    required this.timeRemaining,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final formattedLocation = PresentationLocalizer.formatLocation(
      context: context,
      cityName: cityName,
      subAdminArea: subAdministrativeArea,
      countryName: countryName,
      lat: latitude,
      lon: longitude,
    );

    String formattedHijri = customHijriString ?? '-';
    if (customHijriString == null &&
        hijriDay != null &&
        hijriMonthIndex != null &&
        hijriYear != null) {
      final monthName =
          PresentationLocalizer.localizeHijriMonth(context, hijriMonthIndex!);
      formattedHijri = '$hijriDay $monthName $hijriYear';
    }

    final localizedNextPrayer = nextPrayerNameRaw != null
        ? PresentationLocalizer.localizePrayerNameRaw(
            context,
            nextPrayerNameRaw!,
          )
        : '-';

    final showCurrentPrayer = currentPrayerNameRaw != null &&
        currentPrayerNameRaw!.toLowerCase() != 'sunrise';
    final localizedCurrentPrayer = showCurrentPrayer
        ? PresentationLocalizer.localizePrayerNameRaw(
            context,
            currentPrayerNameRaw!,
          )
        : null;

    return Column(
      children: [
        Text(
          formattedLocation,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          formattedHijri,
          style: textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.lg,
          ),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                l10n.prayerNextPrayer,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                children: [
                  Text(
                    localizedNextPrayer,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  if (nextPrayerTimeFormatted != null &&
                      nextPrayerTimeFormatted!.isNotEmpty)
                    Text(
                      nextPrayerTimeFormatted!,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onPrimaryContainer
                            .withValues(alpha: 0.85),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${l10n.prayerRemainingTime}: $timeRemaining',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              if (localizedCurrentPrayer != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color:
                        colorScheme.onPrimaryContainer.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.prayerCurrentLabel(localizedCurrentPrayer),
                    key: const ValueKey('prayerHeaderCurrentPrayerLabel'),
                    textAlign: TextAlign.center,
                    style: textTheme.labelMedium?.copyWith(
                      color:
                          colorScheme.onPrimaryContainer.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
