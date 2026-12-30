import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../application/providers/religious_days_provider.dart';
import '../../domain/entities/religious_day_event.dart';
import '../../domain/services/upcoming_religious_days_resolver.dart';
import '../utils/religious_days_localizer.dart';

class ReligiousDaysCalendarScreen extends ConsumerStatefulWidget {
  const ReligiousDaysCalendarScreen({super.key});

  @override
  ConsumerState<ReligiousDaysCalendarScreen> createState() =>
      _ReligiousDaysCalendarScreenState();
}

class _ReligiousDaysCalendarScreenState
    extends ConsumerState<ReligiousDaysCalendarScreen> {
  int? _selectedYear;
  ReligiousDayType? _selectedType;

  IconData _iconForType(ReligiousDayType type) {
    return switch (type) {
      ReligiousDayType.kandil => Icons.nights_stay_outlined,
      ReligiousDayType.bayram => Icons.mosque_outlined,
      ReligiousDayType.religiousDay => Icons.event_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final calendarAsync = ref.watch(religiousDaysCalendarProvider);
    final referenceDate = ref.watch(religiousDaysReferenceDateProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.religiousDaysCalendarTitle),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: calendarAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Text(
                    l10n.religiousDaysLoadFailed,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              data: (calendar) {
                final availableYears = calendar.events
                    .map((e) => e.startDate.year)
                    .toSet()
                    .toList()
                  ..sort();

                final effectiveYear = _selectedYear != null &&
                        availableYears.contains(_selectedYear)
                    ? _selectedYear
                    : null;

                final filteredEvents = calendar.events.where((event) {
                  if (effectiveYear != null &&
                      event.startDate.year != effectiveYear) {
                    return false;
                  }
                  if (_selectedType != null && event.type != _selectedType) {
                    return false;
                  }
                  return true;
                }).toList(growable: false);

                return ListView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  children: [
                    AppCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(AppBorderRadius.lg),
                            ),
                            child: SizedBox(
                              height: 132,
                              width: double.infinity,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    AppAssets.religiousDaysBanner,
                                    fit: BoxFit.cover,
                                    excludeFromSemantics: true,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: colorScheme.primaryContainer
                                          .withValues(alpha: 0.55),
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.calendar_month_outlined,
                                        color: colorScheme.onPrimaryContainer,
                                        size: 36,
                                      ),
                                    ),
                                  ),
                                  if (isDark)
                                    ColoredBox(
                                      color: colorScheme.surface
                                          .withValues(alpha: 0.25),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.religiousDaysCalendarTitle,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  l10n.religiousDaysCalendarFootnote(
                                    calendar.coverageStart.year,
                                    calendar.coverageEnd.year,
                                  ),
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        ChoiceChip(
                          key: const ValueKey('religiousDaysYear_all'),
                          label: Text(l10n.religiousDaysFilterAll),
                          selected: effectiveYear == null,
                          onSelected: (_) => setState(() {
                            _selectedYear = null;
                          }),
                        ),
                        for (final year in availableYears)
                          ChoiceChip(
                            key: ValueKey('religiousDaysYear_$year'),
                            label: Text('$year'),
                            selected: effectiveYear == year,
                            onSelected: (_) => setState(() {
                              _selectedYear = year;
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        ChoiceChip(
                          key: const ValueKey('religiousDaysType_all'),
                          label: Text(l10n.religiousDaysFilterAll),
                          selected: _selectedType == null,
                          onSelected: (_) => setState(() {
                            _selectedType = null;
                          }),
                        ),
                        for (final type in ReligiousDayType.values)
                          ChoiceChip(
                            key: ValueKey('religiousDaysType_${type.name}'),
                            label: Text(
                              ReligiousDaysLocalizer.categoryLabel(
                                context,
                                type,
                              ),
                            ),
                            selected: _selectedType == type,
                            onSelected: (_) => setState(() {
                              _selectedType = type;
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (filteredEvents.isEmpty)
                      AppCard(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.lg,
                          ),
                          child: Text(
                            l10n.religiousDaysNoMatchingEvents,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyLarge?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      )
                    else
                      for (final event in filteredEvents) ...[
                        _CalendarEventCard(
                          event: event,
                          icon: _iconForType(event.type),
                          countdown: resolveEventCountdown(
                            event: event,
                            referenceDate: referenceDate,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    const SizedBox(height: AppSpacing.xl),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _CalendarEventCard extends StatelessWidget {
  final ReligiousDayEvent event;
  final IconData icon;
  final UpcomingReligiousDay? countdown;

  const _CalendarEventCard({
    required this.event,
    required this.icon,
    required this.countdown,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final isPassed = countdown == null;
    final isHighlighted = countdown != null &&
        (countdown!.countdownKind == ReligiousDayCountdownKind.today ||
            countdown!.countdownKind == ReligiousDayCountdownKind.tonight ||
            countdown!.countdownKind == ReligiousDayCountdownKind.tomorrow ||
            countdown!.countdownKind ==
                ReligiousDayCountdownKind.ongoingBayram);

    final badgeLabel = isPassed
        ? l10n.religiousDaysStatusPassed
        : ReligiousDaysLocalizer.countdownLabel(context, countdown!);

    final badgeBg = isPassed
        ? colorScheme.surfaceContainerHighest
        : isHighlighted
            ? colorScheme.primaryContainer
            : colorScheme.secondaryContainer.withValues(alpha: 0.85);
    final badgeFg = isPassed
        ? colorScheme.onSurfaceVariant
        : isHighlighted
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSecondaryContainer;

    final hijri = ReligiousDaysLocalizer.formatHijriDate(
      context,
      event.hijriDate,
    );

    return Card(
      key: ValueKey('religiousDayItem_${event.id}'),
      elevation: 0,
      margin: EdgeInsets.zero,
      color: isPassed
          ? colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
          : colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
      shape: RoundedRectangleBorder(
        borderRadius: AppBorderRadius.large,
        side: BorderSide(
          color: isHighlighted
              ? colorScheme.primary.withValues(alpha: 0.4)
              : colorScheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isPassed
                    ? colorScheme.surfaceContainerHighest
                    : colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: AppBorderRadius.medium,
              ),
              child: Icon(
                icon,
                size: 20,
                color: isPassed
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ReligiousDaysLocalizer.eventTitle(context, event.titleKey),
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isPassed
                          ? colorScheme.onSurfaceVariant
                          : colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    ReligiousDaysLocalizer.formatGregorianDate(context, event),
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (hijri != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      hijri,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badgeLabel,
                      style: textTheme.labelMedium?.copyWith(
                        color: badgeFg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
