import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../application/providers/quran_bookmark_provider.dart';
import '../../application/providers/quran_provider.dart';
import '../../domain/entities/quran_bookmark.dart';
import '../../domain/entities/surah.dart';
import '../../domain/services/quran_search_service.dart';

class QuranBookmarksScreen extends ConsumerStatefulWidget {
  const QuranBookmarksScreen({super.key});

  @override
  ConsumerState<QuranBookmarksScreen> createState() =>
      _QuranBookmarksScreenState();
}

class _QuranBookmarksScreenState extends ConsumerState<QuranBookmarksScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _localizedSurahName(
    BuildContext context,
    Surah? surah,
    int surahNumber,
  ) {
    final l10n = context.l10n;
    if (surah == null) {
      return l10n.quranSurahNumber(surahNumber);
    }
    return switch (l10n.localeName.split('_').first) {
      'ar' => surah.nameArabic,
      'tr' => surah.nameTurkish,
      _ => surah.nameTransliteration,
    };
  }

  bool _matchesQuery({
    required QuranBookmark bookmark,
    required Surah? surah,
    required String displayName,
    required String rawQuery,
  }) {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) {
      return true;
    }

    final reference = '${bookmark.surahNumber}:${bookmark.ayahNumber}';
    if (reference.contains(trimmed) ||
        bookmark.surahNumber.toString() == trimmed) {
      return true;
    }

    if (QuranSearchService.containsArabicScript(trimmed)) {
      final normalized = QuranSearchService.normalizeArabic(trimmed);
      if (normalized.isEmpty) {
        return true;
      }
      return (surah != null &&
              QuranSearchService.normalizeArabic(surah.nameArabic)
                  .contains(normalized)) ||
          QuranSearchService.normalizeArabic(displayName).contains(normalized);
    }

    final normalized = QuranSearchService.normalizeLatin(trimmed);
    if (normalized.isEmpty) {
      return true;
    }

    return QuranSearchService.normalizeLatin(displayName)
            .contains(normalized) ||
        (surah != null &&
            (QuranSearchService.normalizeLatin(surah.nameTurkish)
                    .contains(normalized) ||
                QuranSearchService.normalizeLatin(surah.nameEnglish)
                    .contains(normalized) ||
                QuranSearchService.normalizeLatin(surah.nameTransliteration)
                    .contains(normalized)));
  }

  Future<void> _removeBookmarkWithUndo(QuranBookmark bookmark) async {
    final l10n = context.l10n;
    final notifier = ref.read(quranBookmarkNotifierProvider.notifier);

    await notifier.toggleBookmark(
      surahNumber: bookmark.surahNumber,
      ayahNumber: bookmark.ayahNumber,
    );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.quranBookmarkRemoved),
          action: SnackBarAction(
            label: l10n.quranBookmarkUndo,
            onPressed: () {
              notifier.toggleBookmark(
                surahNumber: bookmark.surahNumber,
                ayahNumber: bookmark.ayahNumber,
              );
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final consent = ref.watch(religiousProgressConsentProvider);
    final state = ref.watch(quranBookmarkNotifierProvider);
    final quranState = ref.watch(quranNotifierProvider);
    final allSurahs = ref.read(quranNotifierProvider.notifier).allSurahs;
    final surahsByNumber = <int, Surah>{
      for (final surah in allSurahs) surah.number: surah,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.quranBookmarks),
      ),
      body: SafeArea(
        child: consent.isLoading
            ? const Center(child: CircularProgressIndicator())
            : !consent.granted
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.privacy_tip_outlined, size: 40),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            l10n.quranLocalProgressConsentDesc,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          FilledButton(
                            onPressed: () => context.push(AppRoutes.privacy),
                            child: Text(l10n.privacyReligiousProgressAllow),
                          ),
                        ],
                      ),
                    ),
                  )
                : state.isLoading || quranState.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : state.bookmarks.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    AppAssets.emptyBookmark,
                                    width: 160,
                                    height: 160,
                                    fit: BoxFit.contain,
                                    excludeFromSemantics: true,
                                  ),
                                  const SizedBox(
                                    height: AppSpacing.md,
                                  ),
                                  Text(
                                    l10n.quranNoBookmarksYet,
                                    textAlign: TextAlign.center,
                                    style:
                                        context.textTheme.titleMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : Align(
                            alignment: Alignment.topCenter,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 800),
                              child: Builder(
                                builder: (context) {
                                  final filteredBookmarks =
                                      state.bookmarks.where((bookmark) {
                                    final surah =
                                        surahsByNumber[bookmark.surahNumber];
                                    final name = _localizedSurahName(
                                      context,
                                      surah,
                                      bookmark.surahNumber,
                                    );
                                    return _matchesQuery(
                                      bookmark: bookmark,
                                      surah: surah,
                                      displayName: name,
                                      rawQuery: _searchQuery,
                                    );
                                  }).toList(growable: false);

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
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
                                            'quranBookmarksSearchField',
                                          ),
                                          controller: _searchController,
                                          onChanged: (value) {
                                            setState(() {
                                              _searchQuery = value;
                                            });
                                          },
                                          autocorrect: false,
                                          textInputAction:
                                              TextInputAction.search,
                                          decoration: InputDecoration(
                                            hintText:
                                                l10n.quranBookmarksSearchHint,
                                            prefixIcon:
                                                const Icon(Icons.search),
                                            suffixIcon:
                                                _searchQuery.trim().isNotEmpty
                                                    ? IconButton(
                                                        key: const ValueKey(
                                                          'quranBookmarksClearSearch',
                                                        ),
                                                        icon: const Icon(
                                                          Icons.close,
                                                        ),
                                                        tooltip:
                                                            l10n.quranClearSearch,
                                                        onPressed: () {
                                                          _searchController
                                                              .clear();
                                                          setState(() {
                                                            _searchQuery = '';
                                                          });
                                                        },
                                                      )
                                                    : null,
                                            filled: true,
                                            fillColor: colorScheme
                                                .surfaceContainerHighest,
                                            border: InputBorder.none,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              borderSide: BorderSide.none,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              borderSide: BorderSide(
                                                color: colorScheme.primary,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                          AppSpacing.lg,
                                          0,
                                          AppSpacing.lg,
                                          AppSpacing.sm,
                                        ),
                                        child: Text(
                                          l10n.homeSavedAyahs(
                                            filteredBookmarks.length,
                                          ),
                                          style: context.textTheme.labelLarge
                                              ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      if (filteredBookmarks.isEmpty)
                                        Expanded(
                                          child: Center(
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                AppSpacing.xl,
                                              ),
                                              child: Text(
                                                l10n.quranBookmarksNoResults,
                                                textAlign: TextAlign.center,
                                                style: context
                                                    .textTheme.titleMedium
                                                    ?.copyWith(
                                                  color: colorScheme
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      else
                                        Expanded(
                                          child: ListView.separated(
                                            padding: const EdgeInsets.fromLTRB(
                                              AppSpacing.lg,
                                              0,
                                              AppSpacing.lg,
                                              AppSpacing.xl,
                                            ),
                                            itemCount: filteredBookmarks.length,
                                            separatorBuilder: (_, __) =>
                                                const SizedBox(
                                              height: AppSpacing.sm,
                                            ),
                                            itemBuilder: (context, index) {
                                              final bookmark =
                                                  filteredBookmarks[index];
                                              final surah = surahsByNumber[
                                                  bookmark.surahNumber];
                                              final surahName =
                                                  _localizedSurahName(
                                                context,
                                                surah,
                                                bookmark.surahNumber,
                                              );

                                              return ListTile(
                                                key: ValueKey(
                                                  'bookmarkItem_${bookmark.surahNumber}_${bookmark.ayahNumber}',
                                                ),
                                                tileColor: colorScheme
                                                    .surfaceContainerHighest,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                leading: Icon(
                                                  Icons.bookmark,
                                                  color: colorScheme.primary,
                                                ),
                                                title: Text(
                                                  surahName,
                                                  style: context
                                                      .textTheme.titleMedium
                                                      ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                subtitle: Text(
                                                  '${l10n.quranAyah} ${bookmark.ayahNumber} · '
                                                  '${bookmark.surahNumber}:${bookmark.ayahNumber}',
                                                ),
                                                trailing: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    IconButton(
                                                      key: ValueKey(
                                                        'removeBookmark_${bookmark.surahNumber}_${bookmark.ayahNumber}',
                                                      ),
                                                      icon: const Icon(
                                                        Icons.delete_outline,
                                                      ),
                                                      tooltip: l10n
                                                          .quranBookmarkRemove,
                                                      onPressed: () =>
                                                          _removeBookmarkWithUndo(
                                                        bookmark,
                                                      ),
                                                    ),
                                                    const Icon(
                                                      Icons.chevron_right,
                                                    ),
                                                  ],
                                                ),
                                                onTap: () {
                                                  // Jump directly to exact ayah
                                                  context.push(
                                                    '/quran/surah/${bookmark.surahNumber}?ayah=${bookmark.ayahNumber}',
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
      ),
    );
  }
}
