import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_bookmark_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_bookmark_state.dart';
import 'package:islamfull/features/quran/application/states/quran_state.dart';
import 'package:islamfull/features/quran/domain/entities/quran_bookmark.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/presentation/screens/quran_bookmarks_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

const _sampleSurahs = <Surah>[
  Surah(
    number: 2,
    nameArabic: 'البقرة',
    nameTransliteration: 'Al-Baqarah',
    nameEnglish: 'The Cow',
    nameTurkish: 'Bakara',
    ayahCount: 286,
    revelationType: RevelationType.madinah,
  ),
  Surah(
    number: 36,
    nameArabic: 'يس',
    nameTransliteration: 'Ya-Sin',
    nameEnglish: 'Ya Sin',
    nameTurkish: 'Yâsîn',
    ayahCount: 83,
    revelationType: RevelationType.makkah,
  ),
];

class _GrantedConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: true);
}

class _FakeQuranNotifier extends QuranNotifier {
  @override
  List<Surah> get allSurahs => _sampleSurahs;

  @override
  QuranState build() => const QuranState(
        isLoading: false,
        surahs: _sampleSurahs,
        searchQuery: '',
      );
}

class _InMemoryBookmarkNotifier extends QuranBookmarkNotifier {
  @override
  QuranBookmarkState build() => QuranBookmarkState(
        isLoading: false,
        bookmarks: [
          QuranBookmark(
            surahNumber: 2,
            ayahNumber: 255,
            createdAt: DateTime(2027, 1, 1),
          ),
          QuranBookmark(
            surahNumber: 36,
            ayahNumber: 1,
            createdAt: DateTime(2027, 1, 2),
          ),
        ],
      );

  @override
  Future<void> toggleBookmark({
    required int surahNumber,
    required int ayahNumber,
  }) async {
    final existingIndex = state.bookmarks.indexWhere(
      (b) => b.surahNumber == surahNumber && b.ayahNumber == ayahNumber,
    );
    final updated = List<QuranBookmark>.from(state.bookmarks);
    if (existingIndex >= 0) {
      updated.removeAt(existingIndex);
    } else {
      updated.add(
        QuranBookmark(
          surahNumber: surahNumber,
          ayahNumber: ayahNumber,
          createdAt: DateTime(2027, 1, 3),
        ),
      );
    }
    state = state.copyWith(bookmarks: updated);
  }
}

void main() {
  testWidgets(
    'QuranBookmarksScreen filters bookmarks by Surah name, removes with Undo SnackBar, and restores cleanly',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            religiousProgressConsentProvider.overrideWith(
              _GrantedConsentNotifier.new,
            ),
            quranNotifierProvider.overrideWith(_FakeQuranNotifier.new),
            quranBookmarkNotifierProvider.overrideWith(
              _InMemoryBookmarkNotifier.new,
            ),
          ],
          child: const MaterialApp(
            locale: Locale('tr'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: QuranBookmarksScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Bakara'), findsOneWidget);
      expect(find.text('Yâsîn'), findsOneWidget);

      // Filter by "yasin" (accent-insensitive)
      await tester.enterText(
        find.byKey(const ValueKey('quranBookmarksSearchField')),
        'yasin',
      );
      await tester.pumpAndSettle();
      expect(find.text('Yâsîn'), findsOneWidget);
      expect(find.text('Bakara'), findsNothing);

      // Unmatched query displays empty filter state
      await tester.enterText(
        find.byKey(const ValueKey('quranBookmarksSearchField')),
        'notfound',
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Aramanızla eşleşen yer imi bulunamadı.'),
        findsOneWidget,
      );

      // Clear search restores both
      await tester.tap(
        find.byKey(const ValueKey('quranBookmarksClearSearch')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Bakara'), findsOneWidget);

      // Remove Bakara 2:255 -> SnackBar with Geri Al appears -> tapping Undo restores it!
      await tester.tap(find.byKey(const ValueKey('removeBookmark_2_255')));
      await tester.pumpAndSettle();

      expect(find.text('Bakara'), findsNothing);
      expect(find.text('Yer imi kaldırıldı.'), findsOneWidget);

      await tester.tap(find.text('Geri Al'));
      await tester.pumpAndSettle();
      expect(find.text('Bakara'), findsOneWidget);
    },
  );
}
