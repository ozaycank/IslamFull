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

class ActivityCalendarView extends StatefulWidget {
  final ActivityState state;
  final bool interactionDisabled;
  final ValueChanged<String> onSelectDate;
  final ValueChanged<String> onEditDate;

  const ActivityCalendarView({
    super.key,
    required this.state,
    required this.interactionDisabled,
    required this.onSelectDate,
    required this.onEditDate,
  });

  @override
  State<ActivityCalendarView> createState() => _ActivityCalendarViewState();
}

class _ActivityCalendarViewState extends State<ActivityCalendarView> {
  late DateTime _displayedMonth;

  @override
  void initState() {
    super.initState();
    final initialDate = ActivityDateUtils.parseDate(
      widget.state.selectedDate.isNotEmpty
          ? widget.state.selectedDate
          : (widget.state.todayDate.isNotEmpty
              ? widget.state.todayDate
              : ActivityDateUtils.today()),
    );
    _displayedMonth = DateTime(initialDate.year, initialDate.month);
  }

  void _changeMonth(int delta) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + delta,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final todayStr = widget.state.todayDate.isNotEmpty
        ? widget.state.todayDate
        : ActivityDateUtils.today();
    final today = ActivityDateUtils.parseDate(todayStr);
    final selectedDateStr = widget.state.selectedDate.isNotEmpty
        ? widget.state.selectedDate
        : todayStr;

    final canGoNextMonth = _displayedMonth.year < today.year ||
        (_displayedMonth.year == today.year &&
            _displayedMonth.month < today.month);

    final recordsByDate = widget.state.recordsByDate;
    final selectedRecord = recordsByDate[selectedDateStr];

    final monthPrefix =
        '${_displayedMonth.year.toString().padLeft(4, '0')}-'
        '${_displayedMonth.month.toString().padLeft(2, '0')}-';

    final monthRecords = widget.state.history
        .where(
          (entry) =>
              entry.hasAnyRecordedActivity &&
              entry.date.startsWith(monthPrefix),
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: l10n.activityPreviousMonth,
                    onPressed: () => _changeMonth(-1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      DateFormat.yMMMM(l10n.localeName).format(_displayedMonth),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.activityNextMonth,
                    onPressed: canGoNextMonth ? () => _changeMonth(1) : null,
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              _WeekdayHeaderRow(localeName: l10n.localeName),
              const SizedBox(height: AppSpacing.xs),
              _MonthGrid(
                displayedMonth: _displayedMonth,
                todayStr: todayStr,
                selectedDateStr: selectedDateStr,
                recordsByDate: recordsByDate,
                localeName: l10n.localeName,
                isDisabled: widget.interactionDisabled,
                onSelectDate: widget.onSelectDate,
              ),
              const SizedBox(height: AppSpacing.md),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.lg,
                runSpacing: AppSpacing.xs,
                children: [
                  _LegendItem(
                    color: colorScheme.primary,
                    label: l10n.activityLegendRecorded,
                  ),
                  _LegendItem(
                    color: colorScheme.outlineVariant,
                    isOutlined: true,
                    label: l10n.activityLegendUnrecorded,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.activityCalendarHonestyNote,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        _SelectedDayDetailCard(
          dateStr: selectedDateStr,
          record: selectedRecord,
          customHabits: widget.state.customHabits,
          isDisabled: widget.interactionDisabled,
          onEditDate: () => widget.onEditDate(selectedDateStr),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(title: l10n.activityHistory),
        if (widget.state.history
            .where((entry) => entry.hasAnyRecordedActivity)
            .isEmpty)
          _EmptyHistoryCard(message: l10n.activityHistoryEmptyDesc)
        else if (monthRecords.isEmpty)
          _EmptyHistoryCard(message: l10n.activityMonthEmptyDesc)
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: monthRecords.asMap().entries.map((entry) {
                final index = entry.key;
                final record = entry.value;
                final isLast = index == monthRecords.length - 1;
                return Column(
                  children: [
                    _HistoryRecordTile(
                      record: record,
                      activeHabitIds: widget.state.activeCustomHabits
                          .map((h) => h.id)
                          .toList(),
                      onTap: widget.interactionDisabled
                          ? null
                          : () => widget.onEditDate(record.date),
                    ),
                    if (!isLast) const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

class _WeekdayHeaderRow extends StatelessWidget {
  final String localeName;

  const _WeekdayHeaderRow({required this.localeName});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    // Reference Monday: 2024-01-01 is a Monday.
    final referenceMonday = DateTime(2024, 1, 1);

    return Row(
      children: List<Widget>.generate(7, (index) {
        final day = referenceMonday.add(Duration(days: index));
        final label = DateFormat.E(localeName).format(day);
        return Expanded(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  final DateTime displayedMonth;
  final String todayStr;
  final String selectedDateStr;
  final Map<String, DailyActivity> recordsByDate;
  final String localeName;
  final bool isDisabled;
  final ValueChanged<String> onSelectDate;

  const _MonthGrid({
    required this.displayedMonth,
    required this.todayStr,
    required this.selectedDateStr,
    required this.recordsByDate,
    required this.localeName,
    required this.isDisabled,
    required this.onSelectDate,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final firstOfMonth = DateTime(displayedMonth.year, displayedMonth.month, 1);
    final totalDays =
        ActivityDateUtils.daysInMonth(displayedMonth.year, displayedMonth.month);
    // Monday = 1 .. Sunday = 7 -> leading empty slots = weekday - 1.
    final leadingBlanks = firstOfMonth.weekday - 1;
    final totalCells = leadingBlanks + totalDays;
    final rowCount = (totalCells / 7).ceil();

    return Column(
      children: List<Widget>.generate(rowCount, (rowIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: List<Widget>.generate(7, (colIndex) {
              final cellIndex = (rowIndex * 7) + colIndex;
              final dayNum = cellIndex - leadingBlanks + 1;

              if (dayNum < 1 || dayNum > totalDays) {
                return const Expanded(child: SizedBox(height: 44));
              }

              final date = DateTime(
                displayedMonth.year,
                displayedMonth.month,
                dayNum,
              );
              final dateStr = ActivityDateUtils.normalizeDate(date);
              final isFuture = ActivityDateUtils.isFutureDate(
                dateStr,
                todayStr,
              );
              final isSelected = dateStr == selectedDateStr;
              final isToday = dateStr == todayStr;
              final hasRecord = recordsByDate.containsKey(dateStr);

              final dayText = DateFormat.d(localeName).format(date);

              return Expanded(
                child: Semantics(
                  button: !isFuture,
                  enabled: !isFuture && !isDisabled,
                  selected: isSelected,
                  label: DateFormat.yMMMMd(localeName).format(date),
                  child: InkWell(
                    borderRadius: AppBorderRadius.medium,
                    onTap: isFuture || isDisabled
                        ? null
                        : () => onSelectDate(dateStr),
                    child: Container(
                      height: 44,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colorScheme.primary
                            : hasRecord
                                ? colorScheme.primaryContainer.withValues(
                                    alpha: 0.45,
                                  )
                                : Colors.transparent,
                        borderRadius: AppBorderRadius.medium,
                        border: isToday && !isSelected
                            ? Border.all(
                                color: colorScheme.primary,
                                width: 1.5,
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                dayText,
                                maxLines: 1,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: isSelected || isToday
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isFuture
                                      ? colorScheme.onSurfaceVariant
                                          .withValues(alpha: 0.38)
                                      : isSelected
                                          ? colorScheme.onPrimary
                                          : colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Container(
                            width: 5,
                            height: 5,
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
                ),
              );
            }),
          ),
        );
      }),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final bool isOutlined;
  final String label;

  const _LegendItem({
    required this.color,
    this.isOutlined = false,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOutlined ? Colors.transparent : color,
            border: isOutlined ? Border.all(color: color, width: 1.5) : null,
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SelectedDayDetailCard extends StatelessWidget {
  final String dateStr;
  final DailyActivity? record;
  final List<CustomWorshipHabit> customHabits;
  final bool isDisabled;
  final VoidCallback onEditDate;

  const _SelectedDayDetailCard({
    required this.dateStr,
    required this.record,
    required this.customHabits,
    required this.isDisabled,
    required this.onEditDate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final parsedDate = ActivityDateUtils.parseDate(dateStr);
    final formattedDate = DateFormat.yMMMMd(l10n.localeName).format(parsedDate);
    final hasRecord = record != null && record!.hasAnyRecordedActivity;

    final habitTitleById = {
      for (final habit in customHabits) habit.id: habit.title,
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            formattedDate,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (!hasRecord)
            Text(
              l10n.activityCalendarNoRecordForDay,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            )
          else ...[
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                if (record!.completedPrayerCount > 0)
                  _DetailChip(
                    icon: Icons.mosque_outlined,
                    label: '${record!.completedPrayerCount}/'
                        '${ActivityPrayerType.values.length} '
                        '${l10n.activityPrayers}',
                  ),
                if (record!.quranReadingOccurred)
                  _DetailChip(
                    icon: Icons.menu_book_rounded,
                    label: l10n.activityQuranReading,
                  ),
                if (record!.dhikrOccurred)
                  _DetailChip(
                    icon: Icons.favorite_outline_rounded,
                    label: l10n.activityDhikr,
                  ),
                if (record!.fastingOccurred)
                  _DetailChip(
                    icon: Icons.nights_stay_outlined,
                    label: l10n.activityFasting,
                  ),
                for (final entry in record!.completedCustomHabits.entries)
                  if (entry.value && habitTitleById.containsKey(entry.key))
                    _DetailChip(
                      icon: Icons.check_circle_outline,
                      label: habitTitleById[entry.key]!,
                    ),
              ],
            ),
            if (record!.note.trim().isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.45,
                  ),
                  borderRadius: AppBorderRadius.medium,
                ),
                child: Text(
                  record!.note,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ],
          const SizedBox(height: AppSpacing.md),
          FilledButton.tonalIcon(
            onPressed: isDisabled ? null : onEditDate,
            icon: Icon(
              hasRecord ? Icons.edit_outlined : Icons.add_circle_outline,
              size: 18,
            ),
            label: Text(
              hasRecord ? l10n.activityEditThisDay : l10n.activityLogThisDay,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DetailChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.65),
        borderRadius: AppBorderRadius.circular,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              label,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRecordTile extends StatelessWidget {
  final DailyActivity record;
  final List<String> activeHabitIds;
  final VoidCallback? onTap;

  const _HistoryRecordTile({
    required this.record,
    required this.activeHabitIds,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final parsedDate = ActivityDateUtils.parseDate(record.date);
    final displayDate = DateFormat.yMMMd(l10n.localeName).format(parsedDate);
    final totalRecorded = record.totalRecordedCount(
      activeHabitIds: activeHabitIds,
    );

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.65),
        foregroundColor: colorScheme.onPrimaryContainer,
        child: const Icon(Icons.calendar_today_outlined, size: 18),
      ),
      title: Text(
        displayDate,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        '${record.completedPrayerCount}/${ActivityPrayerType.values.length} '
        '${l10n.activityPrayers} · '
        '${l10n.activityRecordedItemsCount(totalRecorded)}',
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _EmptyHistoryCard extends StatelessWidget {
  final String message;

  const _EmptyHistoryCard({required this.message});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.history_outlined,
                size: 40,
                color: colorScheme.primary.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
