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

/// Gentle, low-pressure interactive practice screen for each ElifBa module.
///
/// Gives immediate constructive feedback and allows learners to retry without
/// exam timers, punitive scores, or red failure alarms.
class ElifbaPracticeScreen extends ConsumerStatefulWidget {
  final ElifbaModuleId moduleId;

  const ElifbaPracticeScreen({
    super.key,
    required this.moduleId,
  });

  @override
  ConsumerState<ElifbaPracticeScreen> createState() =>
      _ElifbaPracticeScreenState();
}

class _ElifbaPracticeScreenState extends ConsumerState<ElifbaPracticeScreen> {
  int _questionIndex = 0;
  String? _selectedOptionId;
  bool _answeredCorrectly = false;
  bool _hadMistakeOnCurrent = false;
  int _firstTryCorrectCount = 0;
  bool _isFinished = false;

  List<ElifbaPracticeQuestion> get _questions =>
      ElifbaCurriculum.practiceFor(widget.moduleId);

  void _handleSelectOption(ElifbaPracticeOption option) {
    if (_answeredCorrectly) {
      return;
    }

    final question = _questions[_questionIndex];
    final isCorrect = option.id == question.correctOptionId;

    setState(() {
      _selectedOptionId = option.id;
      if (isCorrect) {
        _answeredCorrectly = true;
        if (!_hadMistakeOnCurrent) {
          _firstTryCorrectCount++;
        }
      } else {
        _hadMistakeOnCurrent = true;
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex < _questions.length - 1) {
      setState(() {
        _questionIndex++;
        _selectedOptionId = null;
        _answeredCorrectly = false;
        _hadMistakeOnCurrent = false;
      });
      return;
    }

    setState(() => _isFinished = true);
    unawaited(
      ref.read(elifbaProgressProvider.notifier).recordPracticeCompletion(
            moduleId: widget.moduleId,
            score: _firstTryCorrectCount,
          ),
    );
  }

  void _restart() {
    setState(() {
      _questionIndex = 0;
      _selectedOptionId = null;
      _answeredCorrectly = false;
      _hadMistakeOnCurrent = false;
      _firstTryCorrectCount = 0;
      _isFinished = false;
    });
  }

  ElifbaModuleId? get _nextModuleId {
    final idx = ElifbaModuleId.values.indexOf(widget.moduleId);
    if (idx >= 0 && idx < ElifbaModuleId.values.length - 1) {
      return ElifbaModuleId.values[idx + 1];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final moduleTitle = ElifbaLocalizer.moduleTitle(widget.moduleId, l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.elifbaPracticeScreenTitle(moduleTitle)),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: _questions.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(l10n.emptyStateDefaultTitle),
                    ),
                  )
                : _isFinished
                    ? _buildCompletionView(context)
                    : _buildQuestionView(context, colorScheme, textTheme),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionView(
    BuildContext context,
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    final l10n = context.l10n;
    final question = _questions[_questionIndex];
    final promptText = ElifbaLocalizer.practicePrompt(question, l10n);
    final progressValue = (_questionIndex + 1) / _questions.length;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.elifbaPracticeStepCount(
                  _questionIndex + 1,
                  _questions.length,
                ),
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: AppBorderRadius.circular,
          child: LinearProgressIndicator(
            minHeight: 7,
            value: progressValue,
            backgroundColor:
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                promptText,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              if (question.promptArabic != null) ...[
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surface.withValues(alpha: 0.85),
                    borderRadius: AppBorderRadius.large,
                  ),
                  child: ElifbaArabicText(
                    question.promptArabic!,
                    fontSize: 40,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ...question.options.map((option) {
          final isSelected = _selectedOptionId == option.id;
          final isCorrectOption = option.id == question.correctOptionId;
          final subtitle = ElifbaLocalizer.optionSubtitle(option, l10n);

          Color cardColor = colorScheme.surfaceContainerLow;
          Color borderColor = colorScheme.outlineVariant.withValues(alpha: 0.5);
          IconData? trailingIcon;
          Color? trailingColor;

          if (isSelected && isCorrectOption) {
            cardColor = colorScheme.primaryContainer.withValues(alpha: 0.65);
            borderColor = colorScheme.primary;
            trailingIcon = Icons.check_circle;
            trailingColor = colorScheme.primary;
          } else if (isSelected && !isCorrectOption) {
            cardColor = colorScheme.secondaryContainer.withValues(alpha: 0.6);
            borderColor = colorScheme.secondary;
            trailingIcon = Icons.refresh_rounded;
            trailingColor = colorScheme.onSecondaryContainer;
          }

          final isArabicLocale = l10n.localeName.startsWith('ar');
          final showArabicText = option.arabicText != null &&
              (question.promptKind !=
                      ElifbaPracticePromptKind.readVoweledArabic ||
                  isArabicLocale);

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Semantics(
              button: true,
              selected: isSelected,
              child: Card(
                elevation: 0,
                color: cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: AppBorderRadius.large,
                  side: BorderSide(color: borderColor, width: 1.5),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _handleSelectOption(option),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        if (showArabicText) ...[
                          ElifbaArabicText(
                            option.arabicText!,
                            fontSize: 30,
                          ),
                          const SizedBox(width: AppSpacing.md),
                        ],
                        Expanded(
                          child: subtitle.isNotEmpty
                              ? Text(
                                  subtitle,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                        if (trailingIcon != null)
                          Icon(trailingIcon, color: trailingColor),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
        if (_selectedOptionId != null) ...[
          const SizedBox(height: AppSpacing.md),
          Semantics(
            liveRegion: true,
            child: AppCard(
              backgroundColor: _answeredCorrectly
                  ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                  : colorScheme.secondaryContainer.withValues(alpha: 0.45),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _answeredCorrectly
                        ? Icons.check_circle_outline
                        : Icons.info_outline,
                    color: _answeredCorrectly
                        ? colorScheme.primary
                        : colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      _answeredCorrectly
                          ? l10n.elifbaPracticeCorrectFeedback
                          : l10n.elifbaPracticeTryAgainFeedback,
                      style: textTheme.bodyMedium?.copyWith(height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        if (_answeredCorrectly) ...[
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: _nextQuestion,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text(
              _questionIndex < _questions.length - 1
                  ? l10n.elifbaPracticeNextQuestion
                  : l10n.elifbaPracticeFinishButton,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }

  Widget _buildCompletionView(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final nextModule = _nextModuleId;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        AppCard(
          backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.35),
          child: Column(
            children: [
              Icon(
                Icons.verified_outlined,
                size: 52,
                color: colorScheme.primary,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.elifbaPracticeCompleteTitle,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.elifbaPracticeCompleteDesc(
                  _firstTryCorrectCount,
                  _questions.length,
                ),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  OutlinedButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay_rounded),
                    label: Text(l10n.elifbaPracticeRetryButton),
                  ),
                  if (nextModule != null)
                    FilledButton.icon(
                      onPressed: () => context.pushReplacement(
                        AppRoutes.elifbaLessonPath(nextModule),
                      ),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(l10n.elifbaNextModuleButton),
                    )
                  else
                    FilledButton.icon(
                      onPressed: () => context.go(AppRoutes.quran),
                      icon: const Icon(Icons.menu_book_rounded),
                      label: Text(l10n.elifbaOpenQuranButton),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
