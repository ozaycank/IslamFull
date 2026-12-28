import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../domain/activity_models.dart';
import '../utils/activity_presentation_utils.dart';

/// Result returned when adding or editing a personal worship goal.
class CustomHabitFormResult {
  final String title;
  final ActivityHabitIcon icon;

  const CustomHabitFormResult({
    required this.title,
    required this.icon,
  });
}

/// Shows a bottom sheet to add a new personal worship goal or edit an existing one.
Future<CustomHabitFormResult?> showCustomHabitEditorSheet(
  BuildContext context, {
  CustomWorshipHabit? existingHabit,
  required List<String> existingActiveTitles,
}) {
  return showModalBottomSheet<CustomHabitFormResult>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppBorderRadius.xl),
      ),
    ),
    builder: (sheetContext) => _CustomHabitEditorSheet(
      existingHabit: existingHabit,
      existingActiveTitles: existingActiveTitles,
    ),
  );
}

class _CustomHabitEditorSheet extends StatefulWidget {
  final CustomWorshipHabit? existingHabit;
  final List<String> existingActiveTitles;

  const _CustomHabitEditorSheet({
    this.existingHabit,
    required this.existingActiveTitles,
  });

  @override
  State<_CustomHabitEditorSheet> createState() =>
      _CustomHabitEditorSheetState();
}

class _CustomHabitEditorSheetState extends State<_CustomHabitEditorSheet> {
  late final TextEditingController _controller;
  late ActivityHabitIcon _selectedIcon;
  String? _errorText;

  bool get _isEditing => widget.existingHabit != null;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.existingHabit?.title ?? '');
    _selectedIcon = widget.existingHabit?.icon ?? ActivityHabitIcon.sparkle;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) {
      return;
    }

    final normalized = trimmed.toLowerCase();
    final originalNormalized = widget.existingHabit?.title.trim().toLowerCase();

    final isDuplicate = widget.existingActiveTitles.any(
      (existing) =>
          existing.trim().toLowerCase() == normalized &&
          existing.trim().toLowerCase() != originalNormalized,
    );

    if (isDuplicate) {
      setState(() {
        _errorText = l10n.activityGoalDuplicateError;
      });
      return;
    }

    Navigator.of(context).pop(
      CustomHabitFormResult(
        title: trimmed,
        icon: _selectedIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final presets = <({String label, ActivityHabitIcon icon})>[
      (label: l10n.activityPresetDuha, icon: ActivityHabitIcon.sun),
      (label: l10n.activityPresetTahajjud, icon: ActivityHabitIcon.moon),
      (label: l10n.activityPresetCharity, icon: ActivityHabitIcon.charity),
      (label: l10n.activityPresetSalawat, icon: ActivityHabitIcon.heart),
      (label: l10n.activityPresetAdhkar, icon: ActivityHabitIcon.sparkle),
    ];

    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isEditing ? l10n.activityEditGoal : l10n.activityAddGoal,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              maxLength: CustomWorshipHabit.maxTitleLength,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.activityGoalNameLabel,
                hintText: l10n.activityGoalNameHint,
                errorText: _errorText,
                border: const OutlineInputBorder(
                  borderRadius: AppBorderRadius.medium,
                ),
              ),
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() => _errorText = null);
                } else {
                  setState(() {});
                }
              },
              onSubmitted: (_) => _submit(),
            ),
            if (!_isEditing) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.activityGoalSuggestionsLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: presets.map((preset) {
                  return ActionChip(
                    avatar: Icon(
                      ActivityPresentationUtils.habitIconData(preset.icon),
                      size: 16,
                      color: colorScheme.primary,
                    ),
                    label: Text(preset.label),
                    onPressed: () {
                      setState(() {
                        _controller.text = preset.label;
                        _selectedIcon = preset.icon;
                        _errorText = null;
                      });
                    },
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.activityGoalIconLabel,
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: ActivityHabitIcon.values.map((icon) {
                final isSelected = icon == _selectedIcon;
                final label = ActivityPresentationUtils.habitIconLabel(
                  icon,
                  l10n,
                );
                return ChoiceChip(
                  selected: isSelected,
                  showCheckmark: false,
                  label: Semantics(
                    label: label,
                    child: Icon(
                      ActivityPresentationUtils.habitIconData(icon),
                      size: 20,
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  onSelected: (_) => setState(() => _selectedIcon = icon),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.activityCancel),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilledButton(
                  onPressed: _controller.text.trim().isEmpty ? null : _submit,
                  child: Text(l10n.activitySave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows a bottom sheet listing personal worship goals with edit, delete, and
/// add controls.
Future<void> showManageCustomHabitsSheet(
  BuildContext context, {
  required List<CustomWorshipHabit> habits,
  required Future<void> Function() onAdd,
  required Future<void> Function(CustomWorshipHabit habit) onEdit,
  required Future<void> Function(CustomWorshipHabit habit) onDelete,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppBorderRadius.xl),
      ),
    ),
    builder: (sheetContext) {
      final l10n = sheetContext.l10n;
      final colorScheme = sheetContext.colorScheme;
      final textTheme = sheetContext.textTheme;

      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.activityManageGoals,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () async {
                      Navigator.of(sheetContext).pop();
                      await onAdd();
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.activityAddGoal),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              if (habits.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Text(
                    l10n.activityPersonalGoalsEmptyDesc,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                )
              else
                ...habits.map((habit) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primaryContainer,
                      foregroundColor: colorScheme.onPrimaryContainer,
                      child: Icon(
                        ActivityPresentationUtils.habitIconData(habit.icon),
                        size: 20,
                      ),
                    ),
                    title: Text(habit.title),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.activityEditGoal,
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () async {
                            Navigator.of(sheetContext).pop();
                            await onEdit(habit);
                          },
                        ),
                        IconButton(
                          tooltip: l10n.activityDeleteGoal,
                          icon: Icon(
                            Icons.delete_outline,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          onPressed: () async {
                            Navigator.of(sheetContext).pop();
                            await onDelete(habit);
                          },
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
      );
    },
  );
}

/// Shows a bottom sheet to create, edit, or remove a personal daily reflection note.
Future<String?> showDailyNoteSheet(
  BuildContext context, {
  required String initialNote,
}) {
  return showModalBottomSheet<String>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppBorderRadius.xl),
      ),
    ),
    builder: (sheetContext) => _DailyNoteSheet(initialNote: initialNote),
  );
}

class _DailyNoteSheet extends StatefulWidget {
  final String initialNote;

  const _DailyNoteSheet({
    required this.initialNote,
  });

  @override
  State<_DailyNoteSheet> createState() => _DailyNoteSheetState();
}

class _DailyNoteSheetState extends State<_DailyNoteSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialNote);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.activityEditNote,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              maxLength: DailyActivity.maxNoteLength,
              maxLines: 4,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.activityNotePlaceholder,
                border: const OutlineInputBorder(
                  borderRadius: AppBorderRadius.medium,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                if (widget.initialNote.trim().isNotEmpty)
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(''),
                    child: Text(l10n.activityRemoveNote),
                  ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.activityCancel),
                ),
                FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pop(_controller.text.trim()),
                  child: Text(l10n.activitySave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Confirms clearing all worship entries for the currently selected day.
Future<bool> showClearDayConfirmationDialog(BuildContext context) async {
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.activityClearDayConfirmTitle),
      content: Text(l10n.activityClearDayConfirmDesc),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.activityCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.activityClearDay),
        ),
      ],
    ),
  );

  return confirmed ?? false;
}
