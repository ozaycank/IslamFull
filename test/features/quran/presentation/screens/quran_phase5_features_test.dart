import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/features/quran/application/providers/quran_bookmark_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_progress_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_reader_settings_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_search_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_translation_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_bookmark_state.dart';
import 'package:islamfull/features/quran/application/states/quran_progress_state.dart';
import 'package:islamfull/features/quran/application/states/quran_reader_settings_state.dart';
import 'package:islamfull/features/quran/application/states/quran_state.dart';
import 'package:islamfull/features/quran/domain/entities/ayah.dart';
import 'package:islamfull/features/quran/domain/entities/quran_reader_settings.dart';
import 'package:islamfull/features/quran/domain/entities/quran_translation.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_repository.dart';
import 'package:islamfull/features/quran/domain/services/quran_search_service.dart';
import 'package:islamfull/features/quran/infrastructure/quran_search_repository.dart';
import 'package:islamfull/features/quran/presentation/screens/quran_home_screen.dart';
import 'package:islamfull/features/quran/presentation/screens/surah_detail_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _FakeQuranRepository implements QuranRepository {
  static const Map<int, Surah> surahsMap = <int, Surah>{
    1: Surah(
      number: 1,
      nameArabic: 'الفاتحة',
      nameTransliteration: 'Al-Fatihah',
      nameEnglish: 'The Opening',
      nameTurkish: 'Fatiha',
      ayahCount: 2,
      revelationType: RevelationType.makkah,
      ayahs: [
        Ayah(
          number: 1,
          numberInSurah: 1,
          text: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
          page: 1,
          hizbQuarter: 1,
          juz: 1,
        ),
        Ayah(
          number: 2,
          numberInSurah: 2,
          text: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ',
          page: 1,
          hizbQuarter: 1,
          juz: 1,
        ),
      ],
    ),
    2: Surah(
      number: 2,
      nameArabic: 'البقرة',
      nameTransliteration: 'Al-Baqarah',
      nameEnglish: 'The Cow',
      nameTurkish: 'Bakara',
      ayahCount: 286,
      revelationType: RevelationType.madinah,
      ayahs: [
        Ayah(
          number: 8,
          numberInSurah: 1,
          text: 'الٓمٓ',
          page: 2,
          hizbQuarter: 1,
          juz: 1,
        ),
        Ayah(
          number: 9,
          numberInSurah: 2,
          text: 'ذَٰلِكَ ٱلْكِتَٰبُ لَا رَيْبَ فِيهِ',
          page: 2,
          hizbQuarter: 1,
          juz: 1,
        ),
      ],
    ),
  };

  @override
  Future<List<Surah>> getSurahs() async => surahsMap.values.toList();

  @override
  Future<Surah> getSurahDetail(int surahNumber) async =>
      surahsMap[surahNumber]!;
}

class _FakeQuranSearchRepository implements QuranSearchRepository {
  @override
  Future<QuranVerseSearchResponse> searchVerses({
    required String query,
    required String languageCode,
    int maxResults = QuranSearchService.defaultMaxResults,
  }) async {
    if (query.toLowerCase().contains('praise')) {
      return const QuranVerseSearchResponse(
        hits: [
          QuranVerseSearchHit(
            surahNumber: 1,
            ayahNumber: 2,
            arabicText: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ',
            translationText: 'All praise belongs to Allah, Lord of the worlds.',
            matchedInArabic: false,
          ),
        ],
        totalMatches: 1,
        maxReturned: 50,
      );
    }
    return QuranVerseSearchResponse.empty;
  }
}

class _FakeQuranNotifier extends QuranNotifier {
  final List<Surah> _catalog = _FakeQuranRepository.surahsMap.values.toList();

  @override
  List<Surah> get allSurahs => _catalog;

  @override
  QuranState build() => QuranState(
        isLoading: false,
        surahs: _catalog,
        searchQuery: '',
      );

  @override
  void searchSurahs(String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) {
      state = state.copyWith(surahs: _catalog, searchQuery: query);
      return;
    }
    state = state.copyWith(
      surahs: _catalog
          .where((s) => s.nameTransliteration.toLowerCase().contains(trimmed))
          .toList(),
      searchQuery: query,
    );
  }
}

class _FakeConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: true);
}

class _FakeProgressNotifier extends QuranProgressNotifier {
  @override
  QuranProgressState build() => const QuranProgressState(isLoading: false);
}

class _FakeBookmarkNotifier extends QuranBookmarkNotifier {
  @override
  QuranBookmarkState build() => const QuranBookmarkState(isLoading: false);
}

class _FakeReaderSettingsNotifier extends QuranReaderSettingsNotifier {
  @override
  QuranReaderSettingsState build() => const QuranReaderSettingsState(
        isLoading: false,
        settings: QuranReaderSettings(
          arabicFontSize: 26,
          translationFontSize: 16,
          showTranslation: true,
        ),
      );

  @override
  Future<void> increaseTranslationFontSize() async {
    state = state.copyWith(
      settings: state.settings.copyWith(
        translationFontSize: state.settings.translationFontSize + 1,
      ),
    );
  }

  @override
  Future<void> decreaseTranslationFontSize() async {
    state = state.copyWith(
      settings: state.settings.copyWith(
        translationFontSize: state.settings.translationFontSize - 1,
      ),
    );
  }
}

void main() {
  setUp(() async {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    await getIt.reset();
    getIt.registerSingleton<QuranRepository>(_FakeQuranRepository());
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets(
    'QuranHomeScreen supports direct surah:ayah jump, Verses tab search, and clear button',
    (tester) async {
      String? jumpedLocation;
      final router = GoRouter(
        initialLocation: AppRoutes.quran,
        routes: [
          GoRoute(
            path: AppRoutes.quran,
            builder: (_, __) => const QuranHomeScreen(),
          ),
          GoRoute(
            path: '${AppRoutes.quran}/${AppRoutes.surahDetailSegment}',
            builder: (_, state) {
              jumpedLocation = state.uri.toString();
              return Scaffold(
                body: Center(child: Text('SURAH_${state.uri}')),
              );
            },
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            religiousProgressConsentProvider.overrideWith(
              _FakeConsentNotifier.new,
            ),
            quranNotifierProvider.overrideWith(_FakeQuranNotifier.new),
            quranProgressNotifierProvider.overrideWith(
              _FakeProgressNotifier.new,
            ),
            quranSearchRepositoryProvider.overrideWithValue(
              _FakeQuranSearchRepository(),
            ),
          ],
          child: MaterialApp.router(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Type 2:255 -> Direct jump banner appears and navigates to /quran/surah/2?ayah=255
      await tester.enterText(
        find.byKey(const ValueKey('quranSearchField')),
        '2:255',
      );
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('quranDirectJumpCard')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('quranClearSearchButton')),
        findsOneWidget,
      );

      // Clear search button resets query
      await tester.tap(find.byKey(const ValueKey('quranClearSearchButton')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('quranDirectJumpCard')), findsNothing);

      // Switch to Verses tab and search "praise"
      await tester.tap(find.byKey(const ValueKey('quranSearchTabVerses')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('quranSearchField')),
        'praise',
      );
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('quranVerseHit_1_2')), findsOneWidget);
      expect(find.text('1 matching verse'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('quranVerseHit_1_2')));
      await tester.pumpAndSettle();
      expect(jumpedLocation, '/quran/surah/1?ayah=2');
    },
  );

  testWidgets(
    'SurahDetailScreen copies ayah, validates jump-to-ayah dialog, adjusts translation size, and navigates next surah',
    (tester) async {
      String? copiedText;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedText = (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
        }
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      final router = GoRouter(
        initialLocation: '${AppRoutes.quran}/surah/1',
        routes: [
          GoRoute(
            path: '${AppRoutes.quran}/${AppRoutes.surahDetailSegment}',
            builder: (_, state) {
              final surahNumber = int.parse(state.pathParameters['id']!);
              return SurahDetailScreen(surahNumber: surahNumber);
            },
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            religiousProgressConsentProvider.overrideWith(
              _FakeConsentNotifier.new,
            ),
            quranBookmarkNotifierProvider.overrideWith(
              _FakeBookmarkNotifier.new,
            ),
            quranProgressNotifierProvider.overrideWith(
              _FakeProgressNotifier.new,
            ),
            quranReaderSettingsNotifierProvider.overrideWith(
              _FakeReaderSettingsNotifier.new,
            ),
            quranTranslationProvider.overrideWith(
              (ref, params) async => <int, QuranTranslation>{
                1: const QuranTranslation(
                  surahNumber: 1,
                  ayahNumber: 1,
                  text: 'In the name of Allah, the Entirely Merciful.',
                  languageCode: 'en',
                ),
                2: const QuranTranslation(
                  surahNumber: 1,
                  ayahNumber: 2,
                  text: 'All praise is due to Allah, Lord of the worlds.',
                  languageCode: 'en',
                ),
              },
            ),
          ],
          child: MaterialApp.router(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Copy Ayah 1 -> writes formatted Arabic + translation + reference to clipboard
      await tester.tap(find.byKey(const ValueKey('copyAyah_1')));
      await tester.pumpAndSettle();

      expect(copiedText, isNotNull);
      expect(copiedText, contains('In the name of Allah'));
      expect(copiedText, contains('Al-Fatihah (1:1)'));

      // 2. Open Jump-to-Ayah dialog -> invalid number shows validation error, valid closes cleanly
      await tester.tap(find.byKey(const ValueKey('quranJumpToAyahButton')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('quranJumpToAyahField')),
        '99',
      );
      await tester.tap(find.byKey(const ValueKey('quranJumpConfirmButton')));
      await tester.pumpAndSettle();
      expect(
        find.text('Please enter a number between 1 and 2.'),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const ValueKey('quranJumpToAyahField')),
        '2',
      );
      await tester.tap(find.byKey(const ValueKey('quranJumpConfirmButton')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('quranJumpToAyahField')), findsNothing);

      // 3. Open reader settings sheet -> increase translation font size from 16 to 17
      await tester.tap(find.byIcon(Icons.format_size));
      await tester.pumpAndSettle();
      expect(find.text('16'), findsOneWidget);
      await tester.tap(
        find.byKey(const ValueKey('increaseTranslationFontSize')),
      );
      await tester.pumpAndSettle();
      expect(find.text('17'), findsOneWidget);

      // Close bottom sheet
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      // 4. Tap Next Surah button in footer -> loads Surah 2 (Al-Baqarah)
      await tester.ensureVisible(
        find.byKey(const ValueKey('quranNextSurahButton')),
      );
      await tester.tap(find.byKey(const ValueKey('quranNextSurahButton')));
      await tester.pumpAndSettle();

      expect(find.text('Al-Baqarah'), findsWidgets);
    },
  );
}
