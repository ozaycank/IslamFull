import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../application/activity_provider.dart';
import '../../domain/activity_prayer_type.dart';
import '../../domain/activity_statistics.dart';
import '../../utils/activity_date_utils.dart';
import '../utils/activity_presentation_utils.dart';

class ActivityInsightsView extends StatefulWidget {
  final ActivityState state;
  final VoidCallback onGoToDaily;

  const ActivityInsightsView({
    super.key,
    required this.state,
    required this.onGoToDaily,
  });

  @override
  State<ActivityInsightsView> createState() => _ActivityInsightsViewState();
}

class _ActivityInsightsViewState extends State<ActivityInsightsView> {
  ActivityInsightsPeriod _selectedPeriod = ActivityInsightsPeriod.week;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final todayStr = widget.state.todayDate.isNotEmpty
        ? widget.state.todayDate
        : ActivityDateUtils.today();

    final insights = (_selectedPeriod == ActivityInsightsPeriod.week
            ? widget.state.weeklyInsights
            : widget.state.monthlyInsights) ??
        ActivityInsightsCalculator.calculate(
          records: widget.state.history,
          todayStr: todayStr,
          period: _selectedPeriod,
          activeHabits: widget.state.customHabits,
        );

    final activeHabits = widget.state.activeCustomHabits;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PeriodToggleBar(
          selectedPeriod: _selectedPeriod,
          onChanged: (period) => setState(() => _selectedPeriod = period),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (!insights.hasRecordedData)
          AppCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Column(
                children: [
                  ExcludeSemantics(
                    child: Icon(
                      Icons.insights_outlined,
                      size: 44,
                      color: colorScheme.primary.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.activityInsightsEmptyTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.activityInsightsEmptyDesc,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.tonal(
                    onPressed: widget.onGoToDaily,
                    child: Text(l10n.activityInsightsGoToDaily),
                  ),
                ],
              ),
            ),
          )
        else ...[
          AppCard(
            backgroundColor:
                colorScheme.primaryContainer.withValues(alpha: 0.35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.activityInsightsRecordedScope(
                    insights.recordedDaysCount,
                    insights.periodDays,
                  ),
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.activityInsightsHonestNote,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(title: l10n.activityStatistics),
          _MetricsGrid(insights: insights),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(title: l10n.activityTrendTitle),
          _TrendChartCard(
            insights: insights,
            localeName: l10n.localeName,
          ),
          const SizedBox(height: AppSpacing.xl),
          SectionHeader(title: l10n.activityPrayerDistributionTitle),
          AppCard(
            child: Column(
              children: ActivityPrayerType.values.asMap().entries.map((entry) {
                final index = entry.key;
                final prayer = entry.value;
                final count = insights.prayerBreakdown[prayer] ?? 0;
                final ratio = insights.recordedDaysCount > 0
                    ? (count / insights.recordedDaysCount).clamp(0.0, 1.0)
                    : 0.0;
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index == ActivityPrayerType.values.length - 1
                        ? 0
                        : AppSpacing.md,
                  ),
                  child: _DistributionBarRow(
                    icon: ActivityPresentationUtils.prayerIcon(prayer),
                    label: ActivityPresentationUtils.localizePrayerType(
                      prayer,
                      l10n,
                    ),
                    valueText: '$count/${insights.recordedDaysCount}',
                    ratio: ratio,
                  ),
                );
              }).toList(),
            ),
          ),
          if (activeHabits.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: l10n.activityGoalsDistributionTitle),
            AppCard(
              child: Column(
                children: activeHabits.asMap().entries.map((entry) {
                  final index = entry.key;
                  final habit = entry.value;
                  final count = insights.customHabitDaysCount[habit.id] ?? 0;
                  final ratio = insights.recordedDaysCount > 0
                      ? (count / insights.recordedDaysCount).clamp(0.0, 1.0)
                      : 0.0;
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom:
                          index == activeHabits.length - 1 ? 0 : AppSpacing.md,
                    ),
                    child: _DistributionBarRow(
                      icon: ActivityPresentationUtils.habitIconData(habit.icon),
                      label: habit.title,
                      valueText: l10n.statsDays(count),
                      ratio: ratio,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _PeriodToggleBar extends StatelessWidget {
  final ActivityInsightsPeriod selectedPeriod;
  final ValueChanged<ActivityInsightsPeriod> onChanged;

  const _PeriodToggleBar({
    required this.selectedPeriod,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    Widget buildOption(ActivityInsightsPeriod period, String label) {
      final isSelected = period == selectedPeriod;
      return Expanded(
        child: Semantics(
          button: true,
          selected: isSelected,
          child: InkWell(
            borderRadius: AppBorderRadius.medium,
            onTap: () => onChanged(period),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primaryContainer
                    : Colors.transparent,
                borderRadius: AppBorderRadius.medium,
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppBorderRadius.large,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          buildOption(ActivityInsightsPeriod.week, l10n.activityPeriodWeek),
          buildOption(ActivityInsightsPeriod.month, l10n.activityPeriodMonth),
        ],
      ),
    );
  }
}

class _MetricsGrid extends StatelessWidget {
  final ActivityPeriodInsights insights;

  const _MetricsGrid({required this.insights});

  String? _deltaCaption(AppLocalizations l10n) {
    if (insights.previousPeriodRecordedDaysCount == 0) {
      return null;
    }
    final delta = insights.recordedDaysDelta;
    if (delta > 0) {
      return l10n.activityDeltaMore(delta);
    }
    if (delta < 0) {
      return l10n.activityDeltaLess(delta.abs());
    }
    return l10n.activityDeltaSame;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final avgFormatted = NumberFormat('0.0', l10n.localeName)
        .format(insights.averagePrayersPerRecordedDay);

    final cards = <Widget>[
      _MetricCard(
        icon: Icons.event_available_outlined,
        label: l10n.activityMetricRecordedDays,
        value: l10n.statsDays(insights.recordedDaysCount),
        caption: _deltaCaption(l10n),
      ),
      _MetricCard(
        icon: Icons.mosque_outlined,
        label: l10n.activityMetricRecordedPrayers,
        value: '${insights.totalRecordedPrayers}',
        caption: l10n.activityAvgPrayersPerRecordedDay(avgFormatted),
      ),
      _MetricCard(
        icon: Icons.menu_book_rounded,
        label: l10n.activityQuranReading,
        value: l10n.statsDays(insights.quranDaysCount),
      ),
      _MetricCard(
        icon: Icons.favorite_outline_rounded,
        label: l10n.activityDhikr,
        value: l10n.statsDays(insights.dhikrDaysCount),
      ),
      _MetricCard(
        icon: Icons.nights_stay_outlined,
        label: l10n.activityFasting,
        value: l10n.statsDays(insights.fastingDaysCount),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final scaledFontSize = MediaQuery.textScalerOf(context).scale(
          context.textTheme.bodyMedium?.fontSize ?? 14,
        );
        final singleColumn =
            constraints.maxWidth < 460 || scaledFontSize >= 20;

        if (singleColumn) {
          return Column(
            children: cards
                .asMap()
                .entries
                .map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(
                      bottom:
                          entry.key == cards.length - 1 ? 0 : AppSpacing.sm,
                    ),
                    child: entry.value,
                  ),
                )
                .toList(),
          );
        }

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: cards[0]),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: cards[1]),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: cards[2]),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: cards[3]),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            cards[4],
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? caption;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: AppBorderRadius.medium,
            ),
            child: Icon(
              icon,
              color: colorScheme.onPrimaryContainer,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (caption != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    caption!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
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

class _TrendChartCard extends StatelessWidget {
  final ActivityPeriodInsights insights;
  final String localeName;

  const _TrendChartCard({
    required this.insights,
    required this.localeName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    const maxBarHeight = 96.0;

    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: insights.trendPoints.asMap().entries.map((entry) {
          final index = entry.key;
          final point = entry.value;

          final label = insights.period == ActivityInsightsPeriod.week
              ? DateFormat.E(localeName).format(
                  ActivityDateUtils.parseDate(point.startDate),
                )
              : l10n.activityTrendWeekLabel(index + 1);

          final barHeight = point.hasRecord
              ? (16.0 + (point.fillRatio * (maxBarHeight - 16.0)))
              : 8.0;

          return Expanded(
            child: Semantics(
              label: '$label: ${point.recordedItems}',
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        point.hasRecord ? '${point.recordedItems}' : '·',
                        maxLines: 1,
                        style: textTheme.labelSmall?.copyWith(
                          color: point.hasRecord
                              ? colorScheme.primary
                              : colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.5),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: maxBarHeight,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: barHeight,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: point.hasRecord
                                ? colorScheme.primary
                                : colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.65),
                            borderRadius: AppBorderRadius.small,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        maxLines: 1,
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _DistributionBarRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String valueText;
  final double ratio;

  const _DistributionBarRow({
    required this.icon,
    required this.label,
    required this.valueText,
    required this.ratio,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              valueText,
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: AppBorderRadius.circular,
          child: LinearProgressIndicator(
            minHeight: 7,
            value: ratio,
            backgroundColor:
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),
      ],
    );
  }
}
