import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../application/providers/quran_progress_provider.dart';
import '../../application/providers/quran_provider.dart';
import '../../application/providers/quran_search_provider.dart';
import '../../application/states/quran_state.dart';
import '../../domain/entities/surah.dart';
import '../../domain/services/quran_search_service.dart';
import '../constants/quran_reader_typography.dart';
import '../widgets/continue_reading_card.dart';
import '../widgets/surah_list_tile.dart';

enum _QuranSearchMode { surahs, verses }

class QuranHomeScreen extends ConsumerStatefulWidget {
  const QuranHomeScreen({super.key});

  @override
  ConsumerState<QuranHomeScreen> createState() => _QuranHomeScreenState();
}

class _QuranHomeScreenState extends ConsumerState<QuranHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _verseSearchDebounce;
  _QuranSearchMode _searchMode = _QuranSearchMode.surahs;
  String _debouncedVerseQuery = '';

  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(quranNotifierProvider).searchQuery;
    if (initialQuery.isNotEmpty) {
      _searchController.text = initialQuery;
      _debouncedVerseQuery = initialQuery.trim();
    }
  }

  @override
  void dispose() {
    _verseSearchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(quranNotifierProvider.notifier).searchSurahs(value);
    setState(() {});

    _verseSearchDebounce?.cancel();
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      if (_debouncedVerseQuery.isNotEmpty) {
        setState(() {
          _debouncedVerseQuery = '';
        });
      }
      return;
    }

    _verseSearchDebounce = Timer(const Duration(milliseconds: 180), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _debouncedVerseQuery = trimmed;
      });
    });
  }

  void _clearSearch() {
    _verseSearchDebounce?.cancel();
    _searchController.clear();
    ref.read(quranNotifierProvider.notifier).searchSurahs('');
    setState(() {
      _debouncedVerseQuery = '';
    });
  }

  void _selectSearchMode(_QuranSearchMode mode) {
    if (_searchMode == mode) {
      return;
    }
    _verseSearchDebounce?.cancel();
    setState(() {
      _searchMode = mode;
      _debouncedVerseQuery = _searchController.text.trim();
    });
  }

  String _localizedSurahName(
    Surah? surah,
    int surahNumber,
    String languageCode,
  ) {
    if (surah == null) {
      return '$surahNumber';
    }
    return switch (languageCode) {
      'ar' => surah.nameArabic,
      'tr' => surah.nameTurkish,
      _ => surah.nameTransliteration,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final languageCode = l10n.localeName.split('_').first;

    final state = ref.watch(
      quranNotifierProvider,
    );
    final notifier = ref.read(
      quranNotifierProvider.notifier,
    );

    final consentGranted = ref.watch(
      religiousProgressConsentProvider.select((consent) => consent.granted),
    );

    final progressState = ref.watch(
      quranProgressNotifierProvider,
    );

    final allSurahs = notifier.allSurahs;
    final surahsByNumber = <int, Surah>{
      for (final surah in allSurahs) surah.number: surah,
    };
    final ayahCountsBySurah = <int, int>{
      for (final surah in allSurahs)
        if (surah.ayahCount > 0) surah.number: surah.ayahCount,
    };

    final rawQuery = _searchController.text.isNotEmpty
        ? _searchController.text
        : state.searchQuery;
    final hasActiveSearch = rawQuery.trim().isNotEmpty;
    final parsedReference = hasActiveSearch
        ? QuranSearchService.parseVerseReference(
            rawQuery,
            ayahCountsBySurah:
                ayahCountsBySurah.isEmpty ? null : ayahCountsBySurah,
          )
        : null;

    final showModeTabs = !state.isLoading &&
        state.failure == null &&
        (allSurahs.isNotEmpty || _searchMode == _QuranSearchMode.verses);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.quranTitle,
        ),
        actions: [
          IconButton(
            key: const ValueKey('quranElifbaAction'),
            icon: const Icon(Icons.school_outlined),
            tooltip: l10n.elifbaTitle,
            onPressed: () => context.push(AppRoutes.elifba),
          ),
          IconButton(
            icon: const Icon(
              Icons.bookmarks,
            ),
            tooltip: l10n.quranBookmarks,
            onPressed: () => context.push(
              '${AppRoutes.quran}/bookmarks',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: l10n.quranSourcesTooltip,
            onPressed: () => context.push(
              '${AppRoutes.quran}/sources',
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 800,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: TextField(
                    key: const ValueKey(
                      'quranSearchField',
                    ),
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    onSubmitted: (value) {
                      _verseSearchDebounce?.cancel();
                      setState(() {
                        _debouncedVerseQuery = value.trim();
                      });
                    },
                    autocorrect: false,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: l10n.quranSearchHint,
                      prefixIcon: const Icon(
                        Icons.search,
                      ),
                      suffixIcon: hasActiveSearch
                          ? IconButton(
                              key: const ValueKey('quranClearSearchButton'),
                              icon: const Icon(Icons.close),
                              tooltip: l10n.quranClearSearch,
                              onPressed: _clearSearch,
                            )
                          : null,
                      filled: true,
                      fillColor: colorScheme.surfaceContainerHighest,
                      border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          16,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          16,
                        ),
                        borderSide: BorderSide(
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
                if (showModeTabs)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    child: Row(
                      children: [
                        ChoiceChip(
                          key: const ValueKey('quranSearchTabSurahs'),
                          label: Text(l10n.quranSearchTabSurahs),
                          selected: _searchMode == _QuranSearchMode.surahs,
                          onSelected: (_) =>
                              _selectSearchMode(_QuranSearchMode.surahs),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        ChoiceChip(
                          key: const ValueKey('quranSearchTabVerses'),
                          label: Text(l10n.quranSearchTabVerses),
                          selected: _searchMode == _QuranSearchMode.verses,
                          onSelected: (_) =>
                              _selectSearchMode(_QuranSearchMode.verses),
                        ),
                      ],
                    ),
                  ),
                if (parsedReference != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    child: AppCard(
                      key: const ValueKey('quranDirectJumpCard'),
                      backgroundColor:
                          colorScheme.primaryContainer.withValues(alpha: 0.45),
                      onTap: () => context.push(
                        '${AppRoutes.quran}/surah/${parsedReference.surahNumber}'
                        '?ayah=${parsedReference.ayahNumber}',
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              l10n.quranSearchJumpToReference(
                                _localizedSurahName(
                                  surahsByNumber[parsedReference.surahNumber],
                                  parsedReference.surahNumber,
                                  languageCode,
                                ),
                                parsedReference.surahNumber,
                                parsedReference.ayahNumber,
                              ),
                              style: context.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_searchMode == _QuranSearchMode.surahs &&
                    !hasActiveSearch &&
                    !state.isLoading &&
                    state.failure == null &&
                    state.surahs.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    child: AppCard(
                      key: const ValueKey('quranElifbaEntryCard'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      backgroundColor:
                          colorScheme.primaryContainer.withValues(alpha: 0.35),
                      onTap: () => context.push(AppRoutes.elifba),
                      child: Row(
                        children: [
                          Icon(
                            Icons.school_outlined,
                            color: colorScheme.primary,
                            size: 22,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.elifbaQuranEntryTitle,
                                  style: context.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  l10n.elifbaQuranEntrySubtitle,
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_searchMode == _QuranSearchMode.surahs &&
                    !hasActiveSearch &&
                    consentGranted &&
                    progressState.lastRead != null &&
                    state.surahs.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: ContinueReadingCard(
                      progress: progressState.lastRead!,
                      surahs: state.surahs,
                      onTap: () {
                        context.push(
                          '${AppRoutes.quran}/surah/'
                          '${progressState.lastRead!.surahNumber}',
                        );
                      },
                    ),
                  ),
                Expanded(
                  child: _searchMode == _QuranSearchMode.verses
                      ? _buildVerseSearchBody(
                          context: context,
                          languageCode: languageCode,
                          surahsByNumber: surahsByNumber,
                          parsedReference: parsedReference,
                        )
                      : _buildSurahBody(
                          context,
                          state,
                          hasDirectJump: parsedReference != null,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSurahBody(
    BuildContext context,
    QuranState state, {
    required bool hasDirectJump,
  }) {
    final l10n = context.l10n;

    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.failure != null) {
      return ErrorStateWidget(
        title: l10n.errorStateDefaultTitle,
        message: l10n.generalError,
        retryText: l10n.retryButton,
        onRetry: () {
          ref.invalidate(
            quranNotifierProvider,
          );
        },
      );
    }

    if (state.surahs.isEmpty) {
      if (hasDirectJump) {
        return const SizedBox.shrink();
      }
      return Center(
        child: Text(
          l10n.quranNoSurahFound,
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),
      itemCount: state.surahs.length,
      separatorBuilder: (_, __) => const SizedBox(
        height: AppSpacing.sm,
      ),
      itemBuilder: (context, index) {
        return SurahListTile(
          surah: state.surahs[index],
        );
      },
    );
  }

  Widget _buildVerseSearchBody({
    required BuildContext context,
    required String languageCode,
    required Map<int, Surah> surahsByNumber,
    required QuranVerseReference? parsedReference,
  }) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final query = _debouncedVerseQuery.trim();
    if (query.length < QuranSearchService.minQueryLength &&
        parsedReference == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.manage_search_rounded,
                size: 40,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.quranSearchVersesMinChars,
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    final searchAsync = ref.watch(
      quranVerseSearchProvider((
        query: query,
        languageCode: languageCode,
      ),),
    );

    return searchAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Text(
            l10n.generalError,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      data: (response) {
        if (response.hits.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Text(
                l10n.quranSearchNoVersesFound,
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final summaryLabel = response.isTruncated
            ? l10n.quranSearchShowingTop(
                response.hits.length,
                response.totalMatches,
              )
            : l10n.quranSearchResultsCount(response.totalMatches);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Text(
                summaryLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                itemCount: response.hits.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final hit = response.hits[index];
                  final surahName = _localizedSurahName(
                    surahsByNumber[hit.surahNumber],
                    hit.surahNumber,
                    languageCode,
                  );

                  return _VerseSearchHitCard(
                    key: ValueKey(
                      'quranVerseHit_${hit.surahNumber}_${hit.ayahNumber}',
                    ),
                    surahName: surahName,
                    hit: hit,
                    query: query,
                    showTranslation: languageCode != 'ar' &&
                        (hit.translationText?.trim().isNotEmpty ?? false),
                    onTap: () => context.push(
                      '${AppRoutes.quran}/surah/${hit.surahNumber}'
                      '?ayah=${hit.ayahNumber}',
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _VerseSearchHitCard extends StatelessWidget {
  final String surahName;
  final QuranVerseSearchHit hit;
  final String query;
  final bool showTranslation;
  final VoidCallback onTap;

  const _VerseSearchHitCard({
    super.key,
    required this.surahName,
    required this.hit,
    required this.query,
    required this.showTranslation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$surahName • ${hit.surahNumber}:${hit.ayahNumber}',
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              hit.arabicText,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: textTheme.titleMedium?.copyWith(
                height: QuranReaderTypography.arabicLineHeight,
                color: colorScheme.onSurface,
              ),
            ),
          ),
          if (showTranslation) ...[
            const SizedBox(height: AppSpacing.xs),
            _HighlightedMatchText(
              text: hit.translationText!,
              query: hit.matchedInArabic ? '' : query,
              baseStyle: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
              highlightStyle: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
                backgroundColor:
                    colorScheme.primaryContainer.withValues(alpha: 0.75),
                fontWeight: FontWeight.w700,
                height: 1.45,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HighlightedMatchText extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle? baseStyle;
  final TextStyle? highlightStyle;

  const _HighlightedMatchText({
    required this.text,
    required this.query,
    required this.baseStyle,
    required this.highlightStyle,
  });

  @override
  Widget build(BuildContext context) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: baseStyle,
      );
    }

    final normalizedQuery = QuranSearchService.normalizeLatin(trimmed);
    if (normalizedQuery.length < QuranSearchService.minQueryLength) {
      return Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: baseStyle,
      );
    }

    // Build character-index mapping from normalized text back to original runes
    // so Turkish/accented characters highlight accurately without shifting.
    final runes = text.runes.toList(growable: false);
    final normalizedChars = <String>[];
    final runeStartOffsets = <int>[];
    final runeEndOffsets = <int>[];

    var utf16Offset = 0;
    for (final rune in runes) {
      final char = String.fromCharCode(rune);
      final normalizedChar = QuranSearchService.normalizeLatin(char);
      final nextOffset = utf16Offset + char.length;
      if (normalizedChar.isNotEmpty) {
        for (var i = 0; i < normalizedChar.length; i++) {
          normalizedChars.add(normalizedChar[i]);
          runeStartOffsets.add(utf16Offset);
          runeEndOffsets.add(nextOffset);
        }
      } else if (char.trim().isEmpty) {
        normalizedChars.add(' ');
        runeStartOffsets.add(utf16Offset);
        runeEndOffsets.add(nextOffset);
      }
      utf16Offset = nextOffset;
    }

    final normalizedText = normalizedChars.join();
    final matchIndex = normalizedText.indexOf(normalizedQuery);
    if (matchIndex < 0) {
      return Text(
        text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: baseStyle,
      );
    }

    final matchEndIndex = matchIndex + normalizedQuery.length - 1;
    final startUtf16 = runeStartOffsets[matchIndex];
    final endUtf16 = runeEndOffsets[matchEndIndex];

    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          if (startUtf16 > 0) TextSpan(text: text.substring(0, startUtf16)),
          TextSpan(
            text: text.substring(startUtf16, endUtf16),
            style: highlightStyle,
          ),
          if (endUtf16 < text.length) TextSpan(text: text.substring(endUtf16)),
        ],
      ),
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
    );
  }
}
