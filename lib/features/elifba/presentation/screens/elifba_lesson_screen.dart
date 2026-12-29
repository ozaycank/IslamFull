import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../application/elifba_progress_provider.dart';
import '../../domain/elifba_curriculum.dart';
import '../../domain/elifba_models.dart';
import '../utils/elifba_localizer.dart';
import '../widgets/elifba_arabic_text.dart';
import '../widgets/elifba_lesson_widgets.dart';

/// Displays individual lessons inside one ElifBa module with interactive
/// letter sheets, examples, completion toggle, and smooth lesson navigation.
class ElifbaLessonScreen extends ConsumerStatefulWidget {
  final ElifbaModuleId moduleId;
  final String? initialLessonId;

  const ElifbaLessonScreen({
    super.key,
    required this.moduleId,
    this.initialLessonId,
  });

  @override
  ConsumerState<ElifbaLessonScreen> createState() => _ElifbaLessonScreenState();
}

class _ElifbaLessonScreenState extends ConsumerState<ElifbaLessonScreen> {
  late int _lessonIndex;
  late final ScrollController _scrollController;

  ElifbaModule get _module => ElifbaCurriculum.moduleOf(widget.moduleId);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _lessonIndex = _resolveInitialIndex();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _recordCurrentVisit();
    });
  }

  @override
  void didUpdateWidget(covariant ElifbaLessonScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.moduleId != widget.moduleId ||
        oldWidget.initialLessonId != widget.initialLessonId) {
      _lessonIndex = _resolveInitialIndex();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _recordCurrentVisit();
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int _resolveInitialIndex() {
    final targetId = widget.initialLessonId;
    if (targetId != null) {
      final index = _module.lessons.indexWhere((l) => l.id == targetId);
      if (index >= 0) {
        return index;
      }
    }
    return 0;
  }

  void _recordCurrentVisit() {
    final lesson = _module.lessons[_lessonIndex];
    unawaited(
      ref.read(elifbaProgressProvider.notifier).recordVisit(
            moduleId: _module.id,
            lessonId: lesson.id,
          ),
    );
  }

  void _selectLesson(int index) {
    if (index < 0 || index >= _module.lessons.length) {
      return;
    }
    setState(() => _lessonIndex = index);
    _recordCurrentVisit();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final module = _module;
    final lesson = module.lessons[_lessonIndex];
    final progressState = ref.watch(elifbaProgressProvider);
    final progressNotifier = ref.read(elifbaProgressProvider.notifier);
    final isCompleted = progressState.progress.isLessonCompleted(lesson.id);

    final moduleTitle = ElifbaLocalizer.moduleTitle(module.id, l10n);
    final lessonTitle = ElifbaLocalizer.lessonTitle(lesson.id, l10n);
    final lessonExplanation = ElifbaLocalizer.lessonExplanation(lesson.id, l10n);
    final lessonTip = ElifbaLocalizer.lessonTip(lesson.id, l10n);

    final hasPrevious = _lessonIndex > 0;
    final hasNext = _lessonIndex < module.lessons.length - 1;
    final isFinalReadingLesson =
        module.id == ElifbaModuleId.reading && !hasNext;

    return Scaffold(
      appBar: AppBar(
        title: Text(moduleTitle),
        actions: [
          IconButton(
            tooltip: l10n.elifbaPracticeButton,
            icon: const Icon(Icons.quiz_outlined),
            onPressed: () =>
                context.push(AppRoutes.elifbaPracticePath(module.id)),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: module.lessons.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final item = entry.value;
                      final selected = idx == _lessonIndex;
                      final done =
                          progressState.progress.isLessonCompleted(item.id);
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(
                          end: AppSpacing.sm,
                        ),
                        child: ChoiceChip(
                          selected: selected,
                          avatar: done
                              ? Icon(
                                  Icons.check_circle,
                                  size: 16,
                                  color: selected
                                      ? colorScheme.onPrimaryContainer
                                      : colorScheme.primary,
                                )
                              : null,
                          label: Text(
                            l10n.elifbaLessonChipLabel(idx + 1),
                          ),
                          onSelected: (_) => _selectLesson(idx),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  backgroundColor:
                      colorScheme.primaryContainer.withValues(alpha: 0.35),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (lesson.featuredSymbol != null) ...[
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xl,
                              vertical: AppSpacing.sm,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.surface.withValues(alpha: 0.85),
                              borderRadius: AppBorderRadius.large,
                            ),
                            child: ElifbaArabicText(
                              lesson.featuredSymbol!,
                              fontSize: 38,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      Text(
                        lessonTitle,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        lessonExplanation,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurface,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          lessonTip,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _buildLessonBody(context, lesson),
                const SizedBox(height: AppSpacing.xl),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilledButton.icon(
                        onPressed: () {
                          progressNotifier.setLessonCompleted(
                            moduleId: module.id,
                            lessonId: lesson.id,
                            completed: !isCompleted,
                          );
                        },
                        icon: Icon(
                          isCompleted
                              ? Icons.check_circle
                              : Icons.check_circle_outline,
                        ),
                        label: Text(
                          isCompleted
                              ? l10n.elifbaLessonCompletedBadge
                              : l10n.elifbaMarkLessonCompleted,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          OutlinedButton.icon(
                            onPressed: hasPrevious
                                ? () => _selectLesson(_lessonIndex - 1)
                                : null,
                            icon: const Icon(Icons.chevron_left),
                            label: Text(l10n.elifbaPreviousLesson),
                          ),
                          if (hasNext)
                            FilledButton.tonalIcon(
                              onPressed: () => _selectLesson(_lessonIndex + 1),
                              icon: const Icon(Icons.chevron_right),
                              label: Text(l10n.elifbaNextLesson),
                            )
                          else
                            FilledButton.tonalIcon(
                              onPressed: () => context.push(
                                AppRoutes.elifbaPracticePath(module.id),
                              ),
                              icon: const Icon(Icons.quiz_outlined),
                              label: Text(l10n.elifbaGoToPractice),
                            ),
                        ],
                      ),
                      if (isFinalReadingLesson) ...[
                        const SizedBox(height: AppSpacing.md),
                        const Divider(height: 1),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          l10n.elifbaReadyForQuranDesc,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () =>
                              context.go('${AppRoutes.quran}/surah/1'),
                          icon: const Icon(Icons.menu_book_rounded),
                          label: Text(l10n.elifbaOpenQuranButton),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLessonBody(BuildContext context, ElifbaLesson lesson) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    switch (lesson.kind) {
      case ElifbaLessonKind.alphabetGrid:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.elifbaTapLetterHint,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            const ElifbaAlphabetGrid(),
          ],
        );

      case ElifbaLessonKind.similarLetters:
      case ElifbaLessonKind.articulationGroups:
        return ElifbaComparisonGroupList(groups: lesson.comparisonGroups);

      case ElifbaLessonKind.positionalTable:
        return const ElifbaPositionalFormsTable(
          letters: ElifbaCurriculum.letters,
        );

      case ElifbaLessonKind.nonConnectors:
      case ElifbaLessonKind.trickyShapes:
        final focus = lesson.focusLetters
            .map(ElifbaCurriculum.letterOf)
            .toList(growable: false);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElifbaPositionalFormsTable(letters: focus),
            if (lesson.examples.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.elifbaExamplesHeader,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ElifbaExamplesList(examples: lesson.examples),
            ],
          ],
        );

      case ElifbaLessonKind.symbolExamples:
      case ElifbaLessonKind.wordBreakdown:
        return ElifbaExamplesList(examples: lesson.examples);

      case ElifbaLessonKind.contrastPairs:
        return ElifbaExamplesList(
          examples: lesson.examples,
          isContrastMode: true,
        );
    }
  }
}
