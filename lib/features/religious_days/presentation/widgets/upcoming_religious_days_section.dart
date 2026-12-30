import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../application/providers/religious_days_provider.dart';
import '../../domain/entities/religious_day_event.dart';
import '../../domain/services/upcoming_religious_days_resolver.dart';
import '../utils/religious_days_localizer.dart';

/// Home screen section displaying the upcoming Kandil / Blessed Night, Eid,
/// and Religious Day based on the offline Türkiye Diyanet calendar asset.
class UpcomingReligiousDaysSection extends ConsumerWidget {
  const UpcomingReligiousDaysSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    final summaryAsync = ref.watch(upcomingReligiousDaysProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                l10n.homeUpcomingReligiousDaysTitle,
                style:
                    textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            TextButton(
              key: const ValueKey('homeViewFullReligiousCalendarButton'),
              onPressed: () {
                GoRouter.maybeOf(context)?.push(AppRoutes.religiousDays);
              },
              child: Text(l10n.religiousDaysViewFullCalendar),
            ),
          ],
        ),
        summaryAsync.when(
          data: (summary) {
            final startYear = summary.coverageStart.year;
            final endYear = summary.coverageEnd.year;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.religiousDaysCalendarFootnote(startYear, endYear),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (summary.isBeyondCoverage || !summary.hasAnyUpcoming)
                  _NoticeCard(
                    icon: Icons.event_busy_outlined,
                    message: l10n.religiousDaysCalendarOutdated(endYear),
                  )
                else ...[
                  _UpcomingReligiousDayCard(
                    categoryType: ReligiousDayType.kandil,
                    icon: Icons.nights_stay_outlined,
                    item: summary.nextKandil,
                    coverageStartYear: startYear,
                    coverageEndYear: endYear,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _UpcomingReligiousDayCard(
                    categoryType: ReligiousDayType.bayram,
                    icon: Icons.mosque_outlined,
                    item: summary.nextBayram,
                    coverageStartYear: startYear,
                    coverageEndYear: endYear,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _UpcomingReligiousDayCard(
                    categoryType: ReligiousDayType.religiousDay,
                    icon: Icons.event_outlined,
                    item: summary.nextReligiousDay,
                    coverageStartYear: startYear,
                    coverageEndYear: endYear,
                  ),
                ],
              ],
            );
          },
          loading: () => Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md),
            child: Card(
              elevation: 0,
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppBorderRadius.large,
              ),
              child: const Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
          ),
          error: (_, __) => Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md),
            child: _NoticeCard(
              icon: Icons.info_outline,
              message: l10n.religiousDaysLoadFailed,
            ),
          ),
        ),
      ],
    );
  }
}

class _UpcomingReligiousDayCard extends StatelessWidget {
  const _UpcomingReligiousDayCard({
    required this.categoryType,
    required this.icon,
    required this.item,
    required this.coverageStartYear,
    required this.coverageEndYear,
  });

  final ReligiousDayType categoryType;
  final IconData icon;
  final UpcomingReligiousDay? item;
  final int coverageStartYear;
  final int coverageEndYear;

  bool _isHighlighted(ReligiousDayCountdownKind kind) {
    return kind == ReligiousDayCountdownKind.today ||
        kind == ReligiousDayCountdownKind.tonight ||
        kind == ReligiousDayCountdownKind.tomorrow ||
        kind == ReligiousDayCountdownKind.ongoingBayram;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    final categoryLabel = ReligiousDaysLocalizer.categoryLabel(
      context,
      categoryType,
    );

    final current = item;
    final highlighted =
        current != null && _isHighlighted(current.countdownKind);

    final badgeBackground = highlighted
        ? colorScheme.primaryContainer
        : colorScheme.secondaryContainer.withValues(alpha: 0.85);
    final badgeForeground = highlighted
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSecondaryContainer;

    final iconBackground = highlighted
        ? colorScheme.primary.withValues(alpha: 0.14)
        : colorScheme.primary.withValues(alpha: 0.1);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: AppBorderRadius.large,
        side: BorderSide(
          color: highlighted
              ? colorScheme.primary.withValues(alpha: 0.35)
              : colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final baseFontSize = textTheme.bodyMedium?.fontSize ?? 14;
            final scaledFontSize = MediaQuery.textScalerOf(context)
                .scale(baseFontSize);
            final compactLayout =
                constraints.maxWidth < 340 || scaledFontSize >= 20;

            final iconBox = Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: AppBorderRadius.medium,
              ),
              child: Icon(icon, size: 20, color: colorScheme.primary),
            );

            if (current == null) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  iconBox,
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          categoryLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.religiousDaysCategoryNoUpcoming(
                            coverageStartYear,
                            coverageEndYear,
                          ),
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            final eventTitle = ReligiousDaysLocalizer.eventTitle(
              context,
              current.event.titleKey,
            );
            final gregorianDate = ReligiousDaysLocalizer.formatGregorianDate(
              context,
              current.event,
            );
            final hijriDate = ReligiousDaysLocalizer.formatHijriDate(
              context,
              current.event.hijriDate,
            );
            final countdownText = ReligiousDaysLocalizer.countdownLabel(
              context,
              current,
            );

            final countdownBadge = Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 2,
                vertical: AppSpacing.xs + 1,
              ),
              decoration: BoxDecoration(
                color: badgeBackground,
                borderRadius: AppBorderRadius.medium,
              ),
              child: Text(
                countdownText,
                style: textTheme.labelMedium?.copyWith(
                  color: badgeForeground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );

            final detailsColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (compactLayout) ...[
                  Text(
                    categoryLabel,
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    eventTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  countdownBadge,
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              categoryLabel,
                              style: textTheme.labelMedium?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              eventTitle,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Flexible(
                        child: Align(
                          alignment: AlignmentDirectional.topEnd,
                          child: countdownBadge,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: AppSpacing.xs + 2),
                Text(
                  gregorianDate,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                if (hijriDate != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    hijriDate,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            );

            if (compactLayout) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  iconBox,
                  const SizedBox(height: AppSpacing.sm),
                  detailsColumn,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                iconBox,
                const SizedBox(width: AppSpacing.md),
                Expanded(child: detailsColumn),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: AppBorderRadius.large,
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
