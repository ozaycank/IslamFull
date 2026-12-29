import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../application/elifba_progress_provider.dart';
import '../../domain/elifba_curriculum.dart';
import '../../domain/elifba_models.dart';
import '../utils/elifba_localizer.dart';
import '../widgets/elifba_arabic_text.dart';

/// Entry hub for the original beginner ElifBa learning module.
class ElifbaHubScreen extends ConsumerWidget {
  const ElifbaHubScreen({super.key});

  Future<void> _confirmResetProgress(
    BuildContext context,
    ElifbaProgressNotifier notifier,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.elifbaResetConfirmTitle),
        content: Text(l10n.elifbaResetConfirmDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.activityCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.elifbaResetAction),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await notifier.resetProgress();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final progressState = ref.watch(elifbaProgressProvider);
    final progressNotifier = ref.read(elifbaProgressProvider.notifier);
    final continueLesson = progressState.continueLesson;
    final hasProgress = progressState.progress.hasAnyProgress;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.elifbaTitle),
        actions: [
          IconButton(
            tooltip: l10n.elifbaSourcesTitle,
            icon: const Icon(Icons.info_outline),
            onPressed: () => context.push(AppRoutes.elifbaSources),
          ),
          if (!progressState.isLoading && hasProgress)
            IconButton(
              tooltip: l10n.elifbaResetAction,
              icon: const Icon(Icons.restart_alt_rounded),
              onPressed: () =>
                  _confirmResetProgress(context, progressNotifier),
            ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                _ElifbaHeroCard(
                  title: l10n.elifbaHubHeadline,
                  subtitle: l10n.elifbaHubSubtitle,
                  scopeBadge: l10n.elifbaScopeBadge,
                ),
                const SizedBox(height: AppSpacing.lg),
                _ProgressAndContinueCard(
                  progressState: progressState,
                  continueLesson: continueLesson,
                  onContinue: () {
                    context.push(
                      AppRoutes.elifbaLessonPath(
                        continueLesson.moduleId,
                        lessonId: continueLesson.id,
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                SectionHeader(title: l10n.elifbaModulesHeader),
                ...ElifbaCurriculum.modules.map((module) {
                  final completedLessons =
                      progressState.completedLessonsInModule(module.id);
                  final totalLessons = module.lessons.length;
                  final isModuleDone =
                      progressState.isModuleCompleted(module.id);
                  final isPracticeDone =
                      progressState.progress.isPracticeCompleted(module.id);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: _ModuleCard(
                      module: module,
                      completedLessons: completedLessons,
                      totalLessons: totalLessons,
                      isModuleCompleted: isModuleDone,
                      isPracticeCompleted: isPracticeDone,
                      onOpenLessons: () {
                        context.push(AppRoutes.elifbaLessonPath(module.id));
                      },
                      onOpenPractice: () {
                        context.push(AppRoutes.elifbaPracticePath(module.id));
                      },
                    ),
                  );
                }),
                const SizedBox(height: AppSpacing.sm),
                AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.menu_book_outlined,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.elifbaScopeNoteTitle,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.elifbaScopeNoteBody,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TextButton(
                                onPressed: () =>
                                    context.push(AppRoutes.elifbaSources),
                                child: Text(l10n.elifbaViewSourcesButton),
                              ),
                            ),
                          ],
                        ),
                      ),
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
}

class _ElifbaHeroCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String scopeBadge;

  const _ElifbaHeroCard({
    required this.title,
    required this.subtitle,
    required this.scopeBadge,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppBorderRadius.lg),
            ),
            child: SizedBox(
              height: 188,
              width: double.infinity,
              child: Image.asset(
                AppAssets.elifbaHero,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, __, ___) => Container(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.55),
                  alignment: Alignment.center,
                  child: const ElifbaArabicText('أ ب ت', fontSize: 44),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: AppBorderRadius.circular,
                  ),
                  child: Text(
                    scopeBadge,
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  title,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressAndContinueCard extends StatelessWidget {
  final ElifbaProgressState progressState;
  final ElifbaLesson continueLesson;
  final VoidCallback onContinue;

  const _ProgressAndContinueCard({
    required this.progressState,
    required this.continueLesson,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final continueModuleTitle =
        ElifbaLocalizer.moduleTitle(continueLesson.moduleId, l10n);
    final continueLessonTitle =
        ElifbaLocalizer.lessonTitle(continueLesson.id, l10n);
    final started = progressState.progress.hasAnyProgress;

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
                l10n.elifbaOverallProgressTitle,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                l10n.elifbaLessonsProgressCount(
                  progressState.completedLessonsCount,
                  progressState.totalLessons,
                ),
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: AppBorderRadius.circular,
            child: LinearProgressIndicator(
              minHeight: 8,
              value: progressState.overallRatio,
              backgroundColor: colorScheme.surface.withValues(alpha: 0.75),
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            started
                ? l10n.elifbaContinueFrom(
                    continueModuleTitle,
                    continueLessonTitle,
                  )
                : l10n.elifbaStartFirstLessonHint,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.icon(
            onPressed: progressState.isLoading ? null : onContinue,
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(
              started ? l10n.elifbaContinueButton : l10n.elifbaStartButton,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final ElifbaModule module;
  final int completedLessons;
  final int totalLessons;
  final bool isModuleCompleted;
  final bool isPracticeCompleted;
  final VoidCallback onOpenLessons;
  final VoidCallback onOpenPractice;

  const _ModuleCard({
    required this.module,
    required this.completedLessons,
    required this.totalLessons,
    required this.isModuleCompleted,
    required this.isPracticeCompleted,
    required this.onOpenLessons,
    required this.onOpenPractice,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final title = ElifbaLocalizer.moduleTitle(module.id, l10n);
    final subtitle = ElifbaLocalizer.moduleSubtitle(module.id, l10n);
    final ratio = totalLessons > 0 ? completedLessons / totalLessons : 0.0;

    return AppCard(
      onTap: onOpenLessons,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(minWidth: 68, minHeight: 54),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isModuleCompleted
                      ? colorScheme.primary
                      : colorScheme.primaryContainer,
                  borderRadius: AppBorderRadius.medium,
                ),
                child: ElifbaArabicText(
                  module.symbolPreview,
                  fontSize: 20,
                  color: isModuleCompleted
                      ? colorScheme.onPrimary
                      : colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.elifbaModuleNumberedTitle(module.order, title),
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (isModuleCompleted)
                          Icon(
                            Icons.check_circle,
                            color: colorScheme.primary,
                            size: 20,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: AppBorderRadius.circular,
            child: LinearProgressIndicator(
              minHeight: 5,
              value: ratio,
              backgroundColor:
                  colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Text(
                l10n.elifbaLessonsProgressCount(completedLessons, totalLessons),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  TextButton.icon(
                    onPressed: onOpenLessons,
                    icon: const Icon(Icons.auto_stories_outlined, size: 18),
                    label: Text(l10n.elifbaOpenLessonButton),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: onOpenPractice,
                    icon: Icon(
                      isPracticeCompleted
                          ? Icons.check_circle_outline
                          : Icons.quiz_outlined,
                      size: 18,
                    ),
                    label: Text(l10n.elifbaPracticeButton),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
