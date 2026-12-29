import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../quran/presentation/constants/quran_reader_typography.dart';
import '../../application/elifba_progress_provider.dart';
import '../../domain/elifba_models.dart';
import '../utils/elifba_localizer.dart';

/// Displays Arabic letters, harakat, and reading examples with guaranteed RTL
/// directionality and generous vertical line-height so diacritics never clip.
class ElifbaArabicText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign textAlign;

  const ElifbaArabicText(
    this.text, {
    super.key,
    this.fontSize = 32,
    this.fontWeight = FontWeight.w600,
    this.color,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Text(
      text,
      textDirection: TextDirection.rtl,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: QuranReaderTypography.arabicLineHeight,
        color: color ?? colorScheme.onSurface,
      ),
    );
  }
}

/// Interactive detail bottom sheet for any of the 28 Arabic letters showing its
/// name, sound clue, traits, four positional shapes, and voweled syllables.
Future<void> showElifbaLetterDetailSheet(
  BuildContext context,
  ElifbaLetter letter,
) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppBorderRadius.xl),
      ),
    ),
    builder: (sheetContext) => _ElifbaLetterDetailSheet(letter: letter),
  );
}

class _ElifbaLetterDetailSheet extends ConsumerWidget {
  final ElifbaLetter letter;

  const _ElifbaLetterDetailSheet({required this.letter});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final audioService = ref.watch(elifbaAudioServiceProvider);

    final name = ElifbaLocalizer.letterName(letter.id, l10n);
    final soundClue = ElifbaLocalizer.letterSoundClue(letter.id, l10n);

    final badges = <String>[
      if (letter.isHeavy) l10n.elifbaTraitHeavy,
      if (letter.isInterdental) l10n.elifbaTraitInterdental,
      if (letter.isThroat) l10n.elifbaTraitThroat,
      if (!letter.connectsAfter) l10n.elifbaTraitNonConnector,
    ];

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: AppBorderRadius.large,
                  ),
                  child: ElifbaArabicText(
                    letter.isolated,
                    fontSize: 38,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        soundClue,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                if (audioService.isAvailable)
                  IconButton(
                    tooltip: l10n.elifbaAudioPlay,
                    onPressed: () => audioService.play(letter.audioAssetKey),
                    icon: Icon(
                      Icons.volume_up_outlined,
                      color: colorScheme.primary,
                    ),
                  ),
              ],
            ),
            if (badges.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: badges.map((label) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: AppBorderRadius.circular,
                    ),
                    child: Text(
                      label,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.elifbaLetterFormsHeader,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  _FormCell(
                    label: l10n.elifbaFormIsolated,
                    arabic: letter.isolated,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FormCell(
                    label: l10n.elifbaFormInitial,
                    arabic: letter.initial,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FormCell(
                    label: l10n.elifbaFormMedial,
                    arabic: letter.medial,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FormCell(
                    label: l10n.elifbaFormFinal,
                    arabic: letter.finalForm,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.elifbaLetterHarakatHeader,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  _FormCell(
                    label: l10n.elifbaMarkFatha,
                    arabic: letter.fathaSyllable,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FormCell(
                    label: l10n.elifbaMarkKasra,
                    arabic: letter.kasraSyllable,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FormCell(
                    label: l10n.elifbaMarkDamma,
                    arabic: letter.dammaSyllable,
                  ),
                ],
              ),
            ),
            if (!audioService.isAvailable) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.elifbaAudioUpcomingNote,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FormCell extends StatelessWidget {
  final String label;
  final String arabic;

  const _FormCell({
    required this.label,
    required this.arabic,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: AppBorderRadius.medium,
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElifbaArabicText(
              arabic,
              fontSize: 28,
            ),
            const SizedBox(height: 2),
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
    );
  }
}
