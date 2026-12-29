import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../application/providers/quran_bookmark_provider.dart';
import '../../application/providers/quran_provider.dart';
import '../../../../core/constants/app_assets.dart';

class QuranBookmarksScreen extends ConsumerWidget {
  const QuranBookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final consent = ref.watch(religiousProgressConsentProvider);
    final state = ref.watch(quranBookmarkNotifierProvider);
    final quranState = ref.watch(quranNotifierProvider);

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
                        : ListView.separated(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            itemCount: state.bookmarks.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (context, index) {
                              final bookmark = state.bookmarks[index];
                              final matchingSurahs = quranState.surahs.where(
                                (s) => s.number == bookmark.surahNumber,
                              );
                              final surah = matchingSurahs.isNotEmpty
                                  ? matchingSurahs.first
                                  : null;
                              final surahName = surah == null
                                  ? l10n.quranSurahNumber(bookmark.surahNumber)
                                  : switch (l10n.localeName) {
                                      'ar' => surah.nameArabic,
                                      'tr' => surah.nameTurkish,
                                      _ => surah.nameTransliteration,
                                    };

                              return ListTile(
                                tileColor: colorScheme.surfaceContainerHighest,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                leading: Icon(
                                  Icons.bookmark,
                                  color: colorScheme.primary,
                                ),
                                title: Text(
                                  surahName,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${l10n.quranAyah} ${bookmark.ayahNumber}',
                                ),
                                trailing: const Icon(Icons.chevron_right),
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
    );
  }
}
