import 'package:flutter/material.dart';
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
import 'package:islamfull/features/quran/application/providers/quran_reader_settings_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_translation_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_bookmark_state.dart';
import 'package:islamfull/features/quran/application/states/quran_progress_state.dart';
import 'package:islamfull/features/quran/application/states/quran_reader_settings_state.dart';
import 'package:islamfull/features/quran/domain/entities/ayah.dart';
import 'package:islamfull/features/quran/domain/entities/quran_translation.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
import 'package:islamfull/features/quran/domain/repositories/quran_repository.dart';
import 'package:islamfull/features/quran/presentation/screens/surah_detail_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  setUp(() async {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    await getIt.reset();
    getIt.registerSingleton<QuranRepository>(_StubQuranRepository());
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets(
    'SurahDetailScreen reloads when notification navigation switches to another Surah',
    (tester) async {
      final router = GoRouter(
        initialLocation: '${AppRoutes.quran}/surah/1?ayah=1',
        routes: [
          GoRoute(
            path: '${AppRoutes.quran}/${AppRoutes.surahDetailSegment}',
            builder: (context, state) {
              final surahNumber = int.parse(state.pathParameters['id']!);
              final ayah = int.tryParse(state.uri.queryParameters['ayah'] ?? '');
              return SurahDetailScreen(
                surahNumber: surahNumber,
                jumpToAyah: ayah,
              );
            },
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            religiousProgressConsentProvider.overrideWith(
              _StubConsentNotifier.new,
            ),
            quranBookmarkNotifierProvider.overrideWith(
              _StubBookmarkNotifier.new,
            ),
            quranProgressNotifierProvider.overrideWith(
              _StubProgressNotifier.new,
            ),
            quranReaderSettingsNotifierProvider.overrideWith(
              _StubReaderSettingsNotifier.new,
            ),
            quranTranslationProvider.overrideWith(
              (ref, params) async => <int, QuranTranslation>{},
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

      expect(find.text('Al-Fatihah'), findsWidgets);

      // Simulate tapping a Daily Verse notification for Surah 112 Ayah 3 while
      // already reading Surah 1.
      router.go('${AppRoutes.quran}/surah/112?ayah=3');
      await tester.pumpAndSettle();

      expect(find.text('Al-Ikhlas'), findsWidgets);
      expect(
        find.textContaining('لَمْ يَلِدْ وَلَمْ يُولَدْ', findRichText: true),
        findsOneWidget,
      );
    },
  );
}

class _StubConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() => const ReligiousProgressConsentState(
        granted: false,
      );
}

class _StubBookmarkNotifier extends QuranBookmarkNotifier {
  @override
  QuranBookmarkState build() => const QuranBookmarkState(isLoading: false);
}

class _StubProgressNotifier extends QuranProgressNotifier {
  @override
  QuranProgressState build() => const QuranProgressState(isLoading: false);
}

class _StubReaderSettingsNotifier extends QuranReaderSettingsNotifier {
  @override
  QuranReaderSettingsState build() => QuranReaderSettingsState.initial();
}

class _StubQuranRepository implements QuranRepository {
  static const _surahs = <int, Surah>{
    1: Surah(
      number: 1,
      nameArabic: 'الفاتحة',
      nameTransliteration: 'Al-Fatihah',
      nameEnglish: 'The Opening',
      nameTurkish: 'Fatiha',
      ayahCount: 1,
      revelationType: RevelationType.makkah,
      ayahs: [
        Ayah(
          number: 1,
          numberInSurah: 1,
          text: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
          page: 1,
          hizbQuarter: 1,
          juz: 1,
        ),
      ],
    ),
    112: Surah(
      number: 112,
      nameArabic: 'الإخلاص',
      nameTransliteration: 'Al-Ikhlas',
      nameEnglish: 'The Sincerity',
      nameTurkish: 'İhlas',
      ayahCount: 4,
      revelationType: RevelationType.makkah,
      ayahs: [
        Ayah(
          number: 6222,
          numberInSurah: 1,
          text: 'قُلْ هُوَ ٱللَّهُ أَحَدٌ',
          page: 604,
          hizbQuarter: 240,
          juz: 30,
        ),
        Ayah(
          number: 6223,
          numberInSurah: 2,
          text: 'ٱللَّهُ ٱلصَّمَدُ',
          page: 604,
          hizbQuarter: 240,
          juz: 30,
        ),
        Ayah(
          number: 6224,
          numberInSurah: 3,
          text: 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
          page: 604,
          hizbQuarter: 240,
          juz: 30,
        ),
        Ayah(
          number: 6225,
          numberInSurah: 4,
          text: 'وَلَمْ يَكُن لَّهُۥ كُفُوًا أَحَدٌۢ',
          page: 604,
          hizbQuarter: 240,
          juz: 30,
        ),
      ],
    ),
  };

  @override
  Future<List<Surah>> getSurahs() async => _surahs.values.toList();

  @override
  Future<Surah> getSurahDetail(int surahNumber) async => _surahs[surahNumber]!;
}
