import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../../menu/application/preferences_provider.dart';
import '../../application/activity_provider.dart';
import '../../domain/activity_models.dart';
import '../../utils/activity_date_utils.dart';
import '../utils/activity_presentation_utils.dart';
import '../widgets/activity_calendar_view.dart';
import '../widgets/activity_daily_view.dart';
import '../widgets/activity_insights_view.dart';
import '../widgets/activity_sheets.dart';

enum _ActivitySection {
  daily,
  calendar,
  insights,
}

/// Personal worship log, history calendar, and honest reflection insights.
///
/// Intentionally avoids scores, streaks, guilt cues, red failure alarms, and
/// competitive gamification mechanics.
class ActivityScreen extends ConsumerStatefulWidget {
  const ActivityScreen({
    super.key,
  });

  @override
  ConsumerState<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends ConsumerState<ActivityScreen> {
  _ActivitySection _activeSection = _ActivitySection.daily;

  void _performHapticIfEnabled() {
    final enabled = ref.read(hapticFeedbackProvider);
    if (enabled) {
      HapticFeedback.lightImpact();
    }
  }

  void _showConsentActionFailure(BuildContext context) {
    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.privacyReligiousProgressActionFailed),
        ),
      );
  }

  Future<void> _handleAddCustomHabit(
    ActivityNotifier notifier,
    ActivityState state,
  ) async {
    final result = await showCustomHabitEditorSheet(
      context,
      existingActiveTitles:
          state.activeCustomHabits.map((habit) => habit.title).toList(),
    );
    if (result == null || !mounted) {
      return;
    }
    _performHapticIfEnabled();
    await notifier.addCustomHabit(title: result.title, icon: result.icon);
  }

  Future<void> _handleEditCustomHabit(
    ActivityNotifier notifier,
    ActivityState state,
    CustomWorshipHabit habit,
  ) async {
    final result = await showCustomHabitEditorSheet(
      context,
      existingHabit: habit,
      existingActiveTitles:
          state.activeCustomHabits.map((entry) => entry.title).toList(),
    );
    if (result == null || !mounted) {
      return;
    }
    _performHapticIfEnabled();
    await notifier.renameCustomHabit(
      habitId: habit.id,
      title: result.title,
      icon: result.icon,
    );
  }

  Future<void> _handleManageCustomHabits(
    ActivityNotifier notifier,
    ActivityState state,
  ) async {
    await showManageCustomHabitsSheet(
      context,
      habits: state.activeCustomHabits,
      onAdd: () => _handleAddCustomHabit(notifier, state),
      onEdit: (habit) => _handleEditCustomHabit(notifier, state, habit),
      onDelete: (habit) async {
        _performHapticIfEnabled();
        await notifier.deleteCustomHabit(habit.id);
      },
    );
  }

  Future<void> _handleEditNote(
    ActivityNotifier notifier,
    ActivityState state,
  ) async {
    final updatedNote = await showDailyNoteSheet(
      context,
      initialNote: state.dailyActivity?.note ?? '',
    );
    if (updatedNote == null || !mounted) {
      return;
    }
    _performHapticIfEnabled();
    await notifier.updateNote(updatedNote);
  }

  Future<void> _handleClearDay(ActivityNotifier notifier) async {
    final confirmed = await showClearDayConfirmationDialog(context);
    if (!confirmed || !mounted) {
      return;
    }
    _performHapticIfEnabled();
    final cleared = await notifier.clearSelectedDay();
    if (!cleared || !mounted) {
      return;
    }

    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.activityDayClearedMessage),
          action: SnackBarAction(
            label: l10n.activityUndo,
            onPressed: () {
              notifier.restoreClearedDay();
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final consentState = ref.watch(religiousProgressConsentProvider);
    final consentNotifier =
        ref.read(religiousProgressConsentProvider.notifier);

    final state = ref.watch(activityNotifierProvider);
    final notifier = ref.read(activityNotifierProvider.notifier);

    final todayDateStr = state.todayDate.isNotEmpty
        ? state.todayDate
        : ActivityDateUtils.today();
    final todayDisplayStr = DateFormat.yMMMMd(l10n.localeName).format(
      ActivityDateUtils.parseDate(todayDateStr),
    );

    final interactionDisabled = state.isLoading || state.isSaving;

    Widget body;

    if (consentState.isLoading) {
      body = Center(
        child: CircularProgressIndicator(
          semanticsLabel: l10n.privacyReligiousProgressTitle,
        ),
      );
    } else if (!consentState.granted) {
      body = ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Text(
            todayDisplayStr,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.activityMotivation,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.privacy_tip_outlined,
                  color: colorScheme.primary,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.privacyReligiousProgressTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.activityReligiousProgressConsentDesc,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                if (consentState.hasError) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.privacyReligiousProgressActionFailed,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                FilledButton.icon(
                  onPressed: consentState.isUpdating
                      ? null
                      : () async {
                          final granted = await consentNotifier.grant();
                          if (!granted && context.mounted) {
                            _showConsentActionFailure(context);
                          }
                        },
                  icon: const Icon(Icons.lock_outline),
                  label: Text(l10n.privacyReligiousProgressAllow),
                ),
              ],
            ),
          ),
        ],
      );
    } else if (state.isLoading && state.dailyActivity == null) {
      body = Center(
        child: CircularProgressIndicator(
          semanticsLabel: l10n.activityTitle,
        ),
      );
    } else if (state.failure != null && state.dailyActivity == null) {
      body = ErrorStateWidget(
        title: l10n.errorStateDefaultTitle,
        message: ActivityPresentationUtils.localizeFailure(
          state.failure!,
          l10n,
        ),
        retryText: l10n.retryButton,
        onRetry: () {
          notifier.loadToday();
        },
      );
    } else {
      body = RefreshIndicator(
        onRefresh: () => notifier.loadDate(
          state.selectedDate.isNotEmpty ? state.selectedDate : todayDateStr,
        ),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            if (state.isSaving) ...[
              LinearProgressIndicator(
                semanticsLabel: l10n.activityTitle,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            if (state.failure != null) ...[
              Semantics(
                liveRegion: true,
                child: AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: colorScheme.error,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          ActivityPresentationUtils.localizeFailure(
                            state.failure!,
                            l10n,
                          ),
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            Text(
              l10n.activityMotivation,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _ActivitySectionBar(
              activeSection: _activeSection,
              onChanged: (section) {
                setState(() => _activeSection = section);
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            switch (_activeSection) {
              _ActivitySection.daily => ActivityDailyView(
                  state: state,
                  interactionDisabled: interactionDisabled,
                  onSelectDate: (date) => notifier.loadDate(date),
                  onJumpToToday: () => notifier.loadToday(),
                  onTogglePrayer: (prayer) {
                    _performHapticIfEnabled();
                    notifier.togglePrayer(prayer);
                  },
                  onMarkAllPrayers: () {
                    _performHapticIfEnabled();
                    notifier.markAllPrayersCompleted();
                  },
                  onToggleQuran: () {
                    _performHapticIfEnabled();
                    notifier.toggleQuranRead();
                  },
                  onToggleDhikr: () {
                    _performHapticIfEnabled();
                    notifier.toggleDhikr();
                  },
                  onToggleFasting: () {
                    _performHapticIfEnabled();
                    notifier.toggleFasting();
                  },
                  onToggleCustomHabit: (habitId) {
                    _performHapticIfEnabled();
                    notifier.toggleCustomHabit(habitId);
                  },
                  onAddCustomHabit: () =>
                      _handleAddCustomHabit(notifier, state),
                  onManageCustomHabits: () =>
                      _handleManageCustomHabits(notifier, state),
                  onEditNote: () => _handleEditNote(notifier, state),
                  onClearDay: () => _handleClearDay(notifier),
                ),
              _ActivitySection.calendar => ActivityCalendarView(
                  state: state,
                  interactionDisabled: interactionDisabled,
                  onSelectDate: (date) => notifier.loadDate(date),
                  onEditDate: (date) {
                    notifier.loadDate(date);
                    setState(() => _activeSection = _ActivitySection.daily);
                  },
                ),
              _ActivitySection.insights => ActivityInsightsView(
                  state: state,
                  onGoToDaily: () {
                    setState(() => _activeSection = _ActivitySection.daily);
                  },
                ),
            },
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.activityTitle),
        elevation: 0,
        actions: [
          if (consentState.granted && !consentState.isLoading)
            IconButton(
              tooltip: l10n.activityManageGoals,
              onPressed: interactionDisabled
                  ? null
                  : () => _handleManageCustomHabits(notifier, state),
              icon: const Icon(Icons.tune_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: body,
          ),
        ),
      ),
    );
  }
}

class _ActivitySectionBar extends StatelessWidget {
  final _ActivitySection activeSection;
  final ValueChanged<_ActivitySection> onChanged;

  const _ActivitySectionBar({
    required this.activeSection,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    Widget buildTab(_ActivitySection section, String label) {
      final isSelected = section == activeSection;
      return Expanded(
        child: Semantics(
          button: true,
          selected: isSelected,
          child: InkWell(
            borderRadius: AppBorderRadius.medium,
            onTap: () => onChanged(section),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.sm + 2,
              ),
              decoration: BoxDecoration(
                color: isSelected ? colorScheme.primary : Colors.transparent,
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
                      ? colorScheme.onPrimary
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
          buildTab(_ActivitySection.daily, l10n.activityTabDaily),
          buildTab(_ActivitySection.calendar, l10n.activityTabCalendar),
          buildTab(_ActivitySection.insights, l10n.activityTabInsights),
        ],
      ),
    );
  }
}
