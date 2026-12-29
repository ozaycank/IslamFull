import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/elifba_curriculum.dart';
import '../../domain/elifba_models.dart';
import '../utils/elifba_localizer.dart';
import 'elifba_arabic_text.dart';

/// Interactive 28-letter Arabic alphabet grid laid out right-to-left in
/// authentic ElifBa reading order.
class ElifbaAlphabetGrid extends StatelessWidget {
  const ElifbaAlphabetGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final scaled = MediaQuery.textScalerOf(context).scale(14) / 14;
            final columns = constraints.maxWidth < 360 || scaled >= 1.6
                ? 3
                : constraints.maxWidth >= 600
                    ? 5
                    : 4;

            final rows = <List<ElifbaLetter>>[];
            for (var i = 0; i < ElifbaCurriculum.letters.length; i += columns) {
              final end = (i + columns).clamp(0, ElifbaCurriculum.letters.length);
              rows.add(ElifbaCurriculum.letters.sublist(i, end));
            }

            return Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                children: rows.map((row) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Row(
                      children: List<Widget>.generate(columns, (index) {
                        if (index >= row.length) {
                          return const Expanded(child: SizedBox.shrink());
                        }
                        final letter = row[index];
                        final name = ElifbaLocalizer.letterName(letter.id, l10n);
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Semantics(
                              button: true,
                              label: name,
                              child: AppCard(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xs,
                                  vertical: AppSpacing.sm,
                                ),
                                onTap: () =>
                                    showElifbaLetterDetailSheet(context, letter),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ElifbaArabicText(
                                      letter.isolated,
                                      fontSize: 32,
                                      color: letter.isHeavy
                                          ? colorScheme.primary
                                          : colorScheme.onSurface,
                                    ),
                                    const SizedBox(height: 2),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        name,
                                        maxLines: 1,
                                        style: textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurfaceVariant,
                                        ),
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
                }).toList(),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.35),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surface.withValues(alpha: 0.85),
                  borderRadius: AppBorderRadius.medium,
                ),
                child: const ElifbaArabicText('لا', fontSize: 28),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.elifbaLamelifNoteTitle,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.elifbaLamelifNoteBody,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Side-by-side cards comparing visually similar or articulation-grouped letters.
class ElifbaComparisonGroupList extends StatelessWidget {
  final List<ElifbaComparisonGroup> groups;

  const ElifbaComparisonGroupList({
    super.key,
    required this.groups,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      children: groups.map((group) {
        final title = ElifbaLocalizer.comparisonGroupTitle(group.id, l10n);
        final desc = ElifbaLocalizer.comparisonGroupDesc(group.id, l10n);

        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  desc,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: group.letters.map((letterId) {
                      final letter = ElifbaCurriculum.letterOf(letterId);
                      final name = ElifbaLocalizer.letterName(letterId, l10n);
                      return InkWell(
                        borderRadius: AppBorderRadius.medium,
                        onTap: () =>
                            showElifbaLetterDetailSheet(context, letter),
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 74),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer
                                .withValues(alpha: 0.45),
                            borderRadius: AppBorderRadius.medium,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ElifbaArabicText(
                                letter.isolated,
                                fontSize: 30,
                                color: colorScheme.onPrimaryContainer,
                              ),
                              Text(
                                name,
                                style: textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Complete 4-form positional table for all 28 Arabic letters (or a focused subset).
class ElifbaPositionalFormsTable extends StatelessWidget {
  final List<ElifbaLetter> letters;

  const ElifbaPositionalFormsTable({
    super.key,
    required this.letters,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              children: [
                _HeaderLabel(l10n.elifbaFormIsolated),
                _HeaderLabel(l10n.elifbaFormInitial),
                _HeaderLabel(l10n.elifbaFormMedial),
                _HeaderLabel(l10n.elifbaFormFinal),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        ...letters.map((letter) {
          final name = ElifbaLocalizer.letterName(letter.id, l10n);
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              onTap: () => showElifbaLetterDetailSheet(context, letter),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (!letter.connectsAfter)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: AppBorderRadius.circular,
                          ),
                          child: Text(
                            l10n.elifbaTraitNonConnector,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElifbaArabicText(letter.isolated, fontSize: 28),
                        ),
                        Expanded(
                          child: ElifbaArabicText(letter.initial, fontSize: 28),
                        ),
                        Expanded(
                          child: ElifbaArabicText(letter.medial, fontSize: 28),
                        ),
                        Expanded(
                          child: ElifbaArabicText(
                            letter.finalForm,
                            fontSize: 28,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _HeaderLabel extends StatelessWidget {
  final String text;

  const _HeaderLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          maxLines: 1,
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Clean list of Arabic reading examples (with syllable breakdown and
/// locale-appropriate phonetic reading guides) or short-vs-long contrast pairs.
class ElifbaExamplesList extends StatelessWidget {
  final List<ElifbaExampleItem> examples;
  final bool isContrastMode;

  const ElifbaExamplesList({
    super.key,
    required this.examples,
    this.isContrastMode = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    if (isContrastMode) {
      return Column(
        children: examples.map((item) {
          final shortGuide = ElifbaLocalizer.exampleReadingGuide(item, l10n);
          final longGuide = ElifbaLocalizer.contrastReadingGuide(item, l10n);

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: AppCard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
                  final stack = constraints.maxWidth < 340 || scale >= 1.6;

                  final shortBox = _ContrastCell(
                    badge: l10n.elifbaShortSoundLabel,
                    arabic: item.arabic,
                    guide: shortGuide,
                    highlighted: false,
                  );

                  final longBox = _ContrastCell(
                    badge: l10n.elifbaLongSoundLabel,
                    arabic: item.contrastArabic ?? item.arabic,
                    guide: longGuide,
                    highlighted: true,
                  );

                  if (stack) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        shortBox,
                        const SizedBox(height: AppSpacing.sm),
                        longBox,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: shortBox),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                        child: Icon(
                          Icons.compare_arrows_rounded,
                          color: colorScheme.primary,
                        ),
                      ),
                      Expanded(child: longBox),
                    ],
                  );
                },
              ),
            ),
          );
        }).toList(),
      );
    }

    return Column(
      children: examples.map((item) {
        final readingGuide = ElifbaLocalizer.exampleReadingGuide(item, l10n);

        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElifbaArabicText(
                  item.arabic,
                  fontSize: 34,
                ),
                if (item.syllables != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      borderRadius: AppBorderRadius.medium,
                    ),
                    child: ElifbaArabicText(
                      item.syllables!,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
                if (readingGuide != null && readingGuide.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    readingGuide,
                    textAlign: TextAlign.center,
                    style: textTheme.titleSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ContrastCell extends StatelessWidget {
  final String badge;
  final String arabic;
  final String? guide;
  final bool highlighted;

  const _ContrastCell({
    required this.badge,
    required this.arabic,
    required this.guide,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: highlighted
            ? colorScheme.primaryContainer.withValues(alpha: 0.5)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: AppBorderRadius.medium,
      ),
      child: Column(
        children: [
          Text(
            badge,
            style: textTheme.labelSmall?.copyWith(
              color: highlighted
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          ElifbaArabicText(
            arabic,
            fontSize: 30,
            color: highlighted
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurface,
          ),
          if (guide != null && guide!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              guide!,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                color: highlighted
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
