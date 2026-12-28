import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../application/activity_provider.dart';
import '../../domain/activity_models.dart';
import '../../domain/activity_prayer_type.dart';
import '../../utils/activity_date_utils.dart';
import '../utils/activity_presentation_utils.dart';
import 'activity_worship_tile.dart';

class ActivityDailyView extends StatelessWidget {
  final ActivityState state;
  final bool interactionDisabled;
  final ValueChanged<String> onSelectDate;
  final VoidCallback onJumpToToday;
  final ValueChanged<ActivityPrayerType> onTogglePrayer;
  final VoidCallback onMarkAllPrayers;
  final VoidCallback onToggleQuran;
  final VoidCallback onToggleDhikr;
  final VoidCallback onToggleFasting;
  final ValueChanged<String> onToggleCustomHabit;
  final VoidCallback onAddCustomHabit;
  final VoidCallback onManageCustomHabits;
  final VoidCallback onEditNote;
  final VoidCallback onClearDay;

  const ActivityDailyView({
    super.key,
    required this.state,
    required this.interactionDisabled,
    required this.onSelectDate,
    required this.onJumpToToday,
    required this.onTogglePrayer,
    required this.onMarkAllPrayers,
    required this.onToggleQuran,
    required this.onToggleDhikr,
    required this.onToggleFasting,
    required this.onToggleCustomHabit,
    required this.onAddCustomHabit,
    required this.onManageCustomHabits,
    required this.onEditNote,
    required this.onClearDay,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final todayDate = state.todayDate.isNotEmpty
        ? state.todayDate
        : ActivityDateUtils.today();
    final selectedDate =
        state.selectedDate.isNotEmpty ? state.selectedDate : todayDate;

    final daily = state.dailyActivity ?? DailyActivity(date: selectedDate);
    final activeHabits = state.activeCustomHabits;
    final activeHabitIds = activeHabits.map((habit) => habit.id).toList();

    final completedPrayerCount = daily.completedPrayerCount;
    final totalTracked =
        ActivityPrayerType.values.length + 3 + activeHabitIds.length;
    final recordedItems = daily.totalRecordedCount(
      activeHabitIds: activeHabitIds,
    );
    final progressRatio =
        totalTracked > 0 ? (recordedItems / totalTracked).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DateStripCard(
          todayDate: todayDate,
          selectedDate: selectedDate,
          recordsByDate: state.recordsByDate,
          isViewingToday: state.isViewingToday,
          isDisabled: interactionDisabled,
          onSelectDate: onSelectDate,
          onJumpToToday: onJumpToToday,
        ),
        const SizedBox(height: AppSpacing.lg),
        _DailyOverviewCard(
          isViewingToday: state.isViewingToday,
          completedPrayerCount: completedPrayerCount,
          recordedItems: recordedItems,
          totalTracked: totalTracked,
          progressRatio: progressRatio,
          hasAnyRecordedActivity: daily.hasAnyRecordedActivity,
          isDisabled: interactionDisabled,
          onClearDay: onClearDay,
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: l10n.activityPrayers,
          actionText: completedPrayerCount < ActivityPrayerType.values.length
              ? l10n.activityMarkAllPrayers
              : null,
          onActionPressed: interactionDisabled ? null : onMarkAllPrayers,
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: ActivityPrayerType.values.map((prayer) {
              final isRecorded = daily.completedPrayers[prayer] ?? false;
              final isLast = prayer == ActivityPrayerType.values.last;
              return Column(
                children: [
                  ActivityWorshipTile(
                    title: ActivityPresentationUtils.localizePrayerType(
                      prayer,
                      l10n,
                    ),
                    icon: ActivityPresentationUtils.prayerIcon(prayer),
                    isRecorded: isRecorded,
                    isDisabled: interactionDisabled,
                    onTap: () => onTogglePrayer(prayer),
                    l10n: l10n,
                  ),
                  if (!isLast) const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: l10n.activityCoreWorshipSection,
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ActivityWorshipTile(
                title: l10n.activityQuranReading,
                icon: Icons.menu_book_rounded,
                isRecorded: daily.quranReadingOccurred,
                isDisabled: interactionDisabled,
                onTap: onToggleQuran,
                l10n: l10n,
              ),
              const Divider(height: 1),
              ActivityWorshipTile(
                title: l10n.activityDhikr,
                icon: Icons.favorite_outline_rounded,
                isRecorded: daily.dhikrOccurred,
                isDisabled: interactionDisabled,
                onTap: onToggleDhikr,
                l10n: l10n,
              ),
              const Divider(height: 1),
              ActivityWorshipTile(
                title: l10n.activityFasting,
                icon: Icons.nights_stay_outlined,
                isRecorded: daily.fastingOccurred,
                isDisabled: interactionDisabled,
                onTap: onToggleFasting,
                l10n: l10n,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: l10n.activityPersonalGoalsSection,
          actionText:
              activeHabits.isNotEmpty ? l10n.activityManageGoals : null,
          onActionPressed: interactionDisabled ? null : onManageCustomHabits,
        ),
        if (activeHabits.isEmpty)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.activityPersonalGoalsEmptyDesc,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.tonalIcon(
                  onPressed: interactionDisabled ? null : onAddCustomHabit,
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.activityAddGoal),
                ),
              ],
            ),
          )
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ...activeHabits.map((habit) {
                  final isRecorded =
                      daily.completedCustomHabits[habit.id] == true;
                  return Column(
                    children: [
                      ActivityWorshipTile(
                        title: habit.title,
                        icon: ActivityPresentationUtils.habitIconData(
                          habit.icon,
                        ),
                        isRecorded: isRecorded,
                        isDisabled: interactionDisabled,
                        onTap: () => onToggleCustomHabit(habit.id),
                        l10n: l10n,
                      ),
                      const Divider(height: 1),
                    ],
                  );
                }),
                InkWell(
                  onTap: interactionDisabled ? null : onAddCustomHabit,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.add_circle_outline,
                          color: colorScheme.primary,
                          size: 22,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            l10n.activityAddGoal,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: l10n.activityNoteSection,
        ),
        AppCard(
          onTap: interactionDisabled ? null : onEditNote,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.edit_note_rounded,
                color: daily.note.trim().isNotEmpty
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
                size: 24,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  daily.note.trim().isNotEmpty
                      ? daily.note
                      : l10n.activityAddNoteHint,
                  style: textTheme.bodyMedium?.copyWith(
                    color: daily.note.trim().isNotEmpty
                        ? colorScheme.onSurface
                        : colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right,
                color: colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DateStripCard extends StatelessWidget {
  final String todayDate;
  final String selectedDate;
  final Map<String, DailyActivity> recordsByDate;
  final bool isViewingToday;
  final bool isDisabled;
  final ValueChanged<String> onSelectDate;
  final VoidCallback onJumpToToday;

  const _DateStripCard({
    required this.todayDate,
    required this.selectedDate,
    required this.recordsByDate,
    required this.isViewingToday,
    required this.isDisabled,
    required this.onSelectDate,
    required this.onJumpToToday,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final selectedDateTime = ActivityDateUtils.parseDate(selectedDate);
    final formattedDate =
        DateFormat.yMMMMd(l10n.localeName).format(selectedDateTime);
    final formattedWeekday =
        DateFormat.EEEE(l10n.localeName).format(selectedDateTime);

    final prevDate = ActivityDateUtils.addDays(selectedDate, -1);
    final nextDate = ActivityDateUtils.addDays(selectedDate, 1);
    final canGoNext = !ActivityDateUtils.isFutureDate(nextDate, todayDate);

    final stripDates = List<String>.generate(
      7,
      (index) => ActivityDateUtils.addDays(todayDate, -(6 - index)),
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: l10n.activityPreviousDay,
                onPressed: isDisabled ? null : () => onSelectDate(prevDate),
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      formattedDate,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formattedWeekday,
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.activityNextDay,
                onPressed: isDisabled || !canGoNext
                    ? null
                    : () => onSelectDate(nextDate),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          if (!isViewingToday) ...[
            const SizedBox(height: AppSpacing.xs),
            Center(
              child: TextButton.icon(
                onPressed: isDisabled ? null : onJumpToToday,
                icon: const Icon(Icons.today_outlined, size: 16),
                label: Text(l10n.activityBackToToday),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
              final useScroll = constraints.maxWidth < 340 || textScale >= 1.4;

              Widget buildChip(String dateStr) {
                final date = ActivityDateUtils.parseDate(dateStr);
                final isSelected = dateStr == selectedDate;
                final isToday = dateStr == todayDate;
                final hasRecord = recordsByDate.containsKey(dateStr);

                final weekdayShort =
                    DateFormat.E(l10n.localeName).format(date);
                final dayNumber = DateFormat.d(l10n.localeName).format(date);

                final chip = Semantics(
                  button: true,
                  selected: isSelected,
                  label: DateFormat.yMMMMd(l10n.localeName).format(date),
                  child: InkWell(
                    borderRadius: AppBorderRadius.medium,
                    onTap: isDisabled ? null : () => onSelectDate(dateStr),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                        horizontal: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colorScheme.primary
                            : isToday
                                ? colorScheme.primaryContainer.withValues(
                                    alpha: 0.45,
                                  )
                                : Colors.transparent,
                        borderRadius: AppBorderRadius.medium,
                        border: isToday && !isSelected
                            ? Border.all(
                                color: colorScheme.primary.withValues(
                                  alpha: 0.4,
                                ),
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              weekdayShort,
                              maxLines: 1,
                              style: textTheme.labelSmall?.copyWith(
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              dayNumber,
                              maxLines: 1,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: hasRecord
                                  ? (isSelected
                                      ? colorScheme.onPrimary
                                      : colorScheme.primary)
                                  : Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );

                if (useScroll) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6),
                    child: SizedBox(width: 56, child: chip),
                  );
                }

                return Expanded(child: chip);
              }

              if (useScroll) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: stripDates.map(buildChip).toList(),
                  ),
                );
              }

              return Row(
                children: stripDates.map(buildChip).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DailyOverviewCard extends StatelessWidget {
  final bool isViewingToday;
  final int completedPrayerCount;
  final int recordedItems;
  final int totalTracked;
  final double progressRatio;
  final bool hasAnyRecordedActivity;
  final bool isDisabled;
  final VoidCallback onClearDay;

  const _DailyOverviewCard({
    required this.isViewingToday,
    required this.completedPrayerCount,
    required this.recordedItems,
    required this.totalTracked,
    required this.progressRatio,
    required this.hasAnyRecordedActivity,
    required this.isDisabled,
    required this.onClearDay,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Text(
                isViewingToday
                    ? l10n.activityToday
                    : l10n.activityDailySummaryTitle,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surface.withValues(alpha: 0.85),
                  borderRadius: AppBorderRadius.circular,
                ),
                child: Text(
                  '$completedPrayerCount/${ActivityPrayerType.values.length} '
                  '${l10n.activityPrayers}',
                  style: textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            hasAnyRecordedActivity
                ? l10n.activityDailyRecordedProgress(
                    recordedItems,
                    totalTracked,
                  )
                : l10n.activityDailyUnrecordedHint,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: AppBorderRadius.circular,
            child: LinearProgressIndicator(
              minHeight: 8,
              value: progressRatio,
              backgroundColor: colorScheme.surface.withValues(alpha: 0.7),
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
            ),
          ),
          if (hasAnyRecordedActivity) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: isDisabled ? null : onClearDay,
                icon: const Icon(Icons.restart_alt_rounded, size: 18),
                label: Text(l10n.activityClearDay),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
