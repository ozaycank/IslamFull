import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../application/salavat_provider.dart';
import '../../../menu/application/preferences_provider.dart';

/// Displays confirmation before resetting ONLY the current Salavat session.
///
/// Permanent lifetime Salavat total is never reset or deleted.
Future<void> confirmResetSalavatSession(
  BuildContext context,
  WidgetRef ref,
) async {
  final l10n = context.l10n;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.salavatResetSessionButton),
      content: Text(l10n.salavatResetSessionConfirm),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(
            MaterialLocalizations.of(context).cancelButtonLabel,
          ),
        ),
        FilledButton(
          key: const ValueKey('salavatConfirmResetSessionButton'),
          onPressed: () {
            ref.read(salavatNotifierProvider.notifier).resetSession();
            Navigator.of(dialogContext).pop();
          },
          child: Text(l10n.salavatResetSessionButton),
        ),
      ],
    ),
  );
}

/// Opens the dedicated Salavat target and feedback settings bottom sheet.
Future<void> showSalavatSettingsSheet(
  BuildContext context,
  WidgetRef ref,
) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => const _SalavatSettingsSheet(),
  );
}

/// Independent Digital Salavat Counter view.
///
/// Strictly separates the resettable [SalavatState.sessionCount] from the
/// permanently preserved [SalavatState.lifetimeTotal].
class SalavatCounterView extends ConsumerWidget {
  const SalavatCounterView({super.key});

  static const String _salavatArabic =
      'اللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ وَعَلَى آلِ سَيِّدِنَا مُحَمَّدٍ';

  void _incrementSalavat(WidgetRef ref) {
    final notifier = ref.read(salavatNotifierProvider.notifier);
    final stateBefore = ref.read(salavatNotifierProvider);
    final reachedTarget = notifier.increment();

    final useGlobalHaptic = ref.read(hapticFeedbackProvider);
    if (!useGlobalHaptic) {
      return;
    }

    if (reachedTarget && stateBefore.hapticOnTarget) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);

    final salavatState = ref.watch(salavatNotifierProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final circleSize =
            (constraints.maxWidth - (AppSpacing.xl * 2)).clamp(176.0, 240.0);

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Permanent Lifetime Total Salavat card (always preserved, non-resettable).
            Container(
              key: const ValueKey('salavatLifetimeCard'),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: colorScheme.secondary.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colorScheme.secondary.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.verified_outlined,
                      color: colorScheme.secondary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.salavatLifetimeLabel,
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          numberFormat.format(salavatState.lifetimeTotal),
                          key: const ValueKey('salavatLifetimeTotalValue'),
                          style: textTheme.headlineSmall?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.salavatLifetimeProtectedNote,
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
            Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                _salavatArabic,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  height: 1.65,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                Text(
                  '${l10n.salavatSessionLabel} · ${l10n.tasbihGoal(salavatState.target)}',
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (salavatState.isTargetReached)
                  Chip(
                    key: const ValueKey('salavatTargetReachedBadge'),
                    avatar: Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                    backgroundColor:
                        colorScheme.primaryContainer.withValues(alpha: 0.55),
                    side: BorderSide(
                      color: colorScheme.primary.withValues(alpha: 0.35),
                    ),
                    label: Text(
                      l10n.salavatTargetReached,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Center(
              child: Semantics(
                button: true,
                liveRegion: true,
                label: l10n.salavatTapToCount,
                value: '${salavatState.sessionCount} / ${salavatState.target}',
                onTap: () => _incrementSalavat(ref),
                child: GestureDetector(
                  key: const ValueKey('salavatTapCircle'),
                  onTap: () => _incrementSalavat(ref),
                  child: SizedBox(
                    width: circleSize,
                    height: circleSize,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: circleSize,
                          height: circleSize,
                          child: CircularProgressIndicator(
                            value: salavatState.sessionProgress,
                            strokeWidth: 8,
                            color: salavatState.isTargetReached
                                ? colorScheme.secondary
                                : colorScheme.primary,
                            backgroundColor:
                                colorScheme.primary.withValues(alpha: 0.14),
                          ),
                        ),
                        Container(
                          width: circleSize - 18,
                          height: circleSize - 18,
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: salavatState.isTargetReached
                                ? colorScheme.secondaryContainer
                                : colorScheme.primaryContainer,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    colorScheme.shadow.withValues(alpha: 0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    numberFormat
                                        .format(salavatState.sessionCount),
                                    key: const ValueKey(
                                      'salavatSessionCountValue',
                                    ),
                                    style: textTheme.displayLarge?.copyWith(
                                      fontSize: 72,
                                      fontWeight: FontWeight.bold,
                                      color: salavatState.isTargetReached
                                          ? colorScheme.onSecondaryContainer
                                          : colorScheme.onPrimaryContainer,
                                    ),
                                  ),
                                  Text(
                                    '/ ${numberFormat.format(salavatState.target)}',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: (salavatState.isTargetReached
                                              ? colorScheme.onSecondaryContainer
                                              : colorScheme.onPrimaryContainer)
                                          .withValues(alpha: 0.72),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                OutlinedButton.icon(
                  key: const ValueKey('salavatSettingsButton'),
                  onPressed: () => showSalavatSettingsSheet(context, ref),
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: Text(l10n.salavatSettingsTitle),
                ),
                OutlinedButton.icon(
                  key: const ValueKey('salavatResetSessionButton'),
                  onPressed: salavatState.sessionCount > 0
                      ? () => confirmResetSalavatSession(context, ref)
                      : null,
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: Text(l10n.salavatResetSessionButton),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.salavatTapToCount,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}

class _SalavatSettingsSheet extends ConsumerStatefulWidget {
  const _SalavatSettingsSheet();

  @override
  ConsumerState<_SalavatSettingsSheet> createState() =>
      _SalavatSettingsSheetState();
}

class _SalavatSettingsSheetState extends ConsumerState<_SalavatSettingsSheet> {
  late final TextEditingController _customTargetController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    final currentTarget = ref.read(salavatNotifierProvider).target;
    _customTargetController = TextEditingController(
      text: currentTarget.toString(),
    );
  }

  @override
  void dispose() {
    _customTargetController.dispose();
    super.dispose();
  }

  void _applyCustomTarget() {
    final l10n = context.l10n;
    final raw = _customTargetController.text.trim();
    final parsed = int.tryParse(raw);
    if (parsed == null || parsed < 1 || parsed > kMaxSalavatTarget) {
      setState(() {
        _errorText = l10n.salavatCustomTargetError;
      });
      return;
    }

    ref.read(salavatNotifierProvider.notifier).setTarget(parsed);
    setState(() {
      _errorText = null;
    });
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final salavatState = ref.watch(salavatNotifierProvider);
    final notifier = ref.read(salavatNotifierProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.sm,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.salavatSettingsTitle,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.tasbihTargetLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final preset in kSalavatPresetTargets)
                    ChoiceChip(
                      key: ValueKey('salavatTargetPreset_$preset'),
                      label: Text('$preset'),
                      selected: salavatState.target == preset,
                      onSelected: (_) {
                        notifier.setTarget(preset);
                        _customTargetController.text = preset.toString();
                        setState(() {
                          _errorText = null;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      key: const ValueKey('salavatCustomTargetField'),
                      controller: _customTargetController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(7),
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onSubmitted: (_) => _applyCustomTarget(),
                      decoration: InputDecoration(
                        labelText: l10n.salavatCustomTargetLabel,
                        hintText: l10n.salavatCustomTargetHint,
                        errorText: _errorText,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: FilledButton(
                      key: const ValueKey('salavatApplyCustomTargetButton'),
                      onPressed: _applyCustomTarget,
                      child: Text(l10n.salavatApplyTarget),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SwitchListTile(
                key: const ValueKey('salavatTargetHapticSwitch'),
                contentPadding: EdgeInsets.zero,
                value: salavatState.hapticOnTarget,
                onChanged: notifier.setHapticOnTarget,
                title: Text(l10n.salavatTargetHapticLabel),
                subtitle: Text(
                  l10n.salavatTargetHapticDesc,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.salavatLifetimeProtectedNote,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
