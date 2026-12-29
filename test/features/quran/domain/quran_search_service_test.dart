import 'package:flutter_test/flutter_test.dart';
import 'package:islamfull/features/quran/domain/entities/quran_reader_config.dart';
import 'package:islamfull/features/quran/domain/entities/quran_reader_settings.dart';
import 'package:islamfull/features/quran/domain/services/quran_search_service.dart';
import 'package:islamfull/features/quran/infrastructure/quran_search_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('QuranSearchService', () {
    test('parses valid surah:ayah references including Arabic-Indic digits', () {
      expect(
        QuranSearchService.parseVerseReference('2:255'),
        const QuranVerseReference(surahNumber: 2, ayahNumber: 255),
      );
      expect(
        QuranSearchService.parseVerseReference(' 114 / 6 '),
        const QuranVerseReference(surahNumber: 114, ayahNumber: 6),
      );
      expect(
        QuranSearchService.parseVerseReference('٢:٢٥٥'),
        const QuranVerseReference(surahNumber: 2, ayahNumber: 255),
      );
      expect(
        QuranSearchService.parseVerseReference(
          '1:8',
          ayahCountsBySurah: const {1: 7},
        ),
        isNull,
      );
      expect(QuranSearchService.parseVerseReference('0:1'), isNull);
      expect(QuranSearchService.parseVerseReference('115:1'), isNull);
      expect(QuranSearchService.parseVerseReference('fatiha'), isNull);
    });

    test('normalizes Arabic diacritics and Alef variants', () {
      expect(
        QuranSearchService.normalizeArabic('ٱللَّهُ نُورُ ٱلسَّمَٰوَٰتِ'),
        'الله نور السموت',
      );
      expect(
        QuranSearchService.normalizeArabic('إِنَّمَا أَعْمَالُ'),
        'انما اعمال',
      );
    });

    test('normalizes Turkish and Latin diacritics and dotless i', () {
      expect(QuranSearchService.normalizeLatin('Sabır'), 'sabir');
      expect(QuranSearchService.normalizeLatin('İBRAHİM'), 'ibrahim');
      expect(QuranSearchService.normalizeLatin('Şükür'), 'sukur');
    });

    test('searches bundled 6,236-verse corpus offline across TR, EN, and AR',
        () async {
      final repo = AssetQuranSearchRepository();

      // Direct verse reference lookup for Ayat al-Kursi (2:255)
      final kursi = await repo.searchVerses(
        query: '2:255',
        languageCode: 'tr',
      );
      expect(kursi.totalMatches, 1);
      expect(kursi.hits.single.surahNumber, 2);
      expect(kursi.hits.single.ayahNumber, 255);
      expect(kursi.hits.single.arabicText, contains('ٱلْحَىُّ ٱلْقَيُّومُ'));
      expect(kursi.hits.single.translationText, isNotEmpty);

      // Turkish accent-insensitive search ("sabir" matches "sabır")
      final trPatience = await repo.searchVerses(
        query: 'sabir',
        languageCode: 'tr',
        maxResults: 10,
      );
      expect(trPatience.totalMatches, greaterThan(10));
      expect(trPatience.hits.length, 10);
      expect(trPatience.isTruncated, isTrue);

      // English translation full-text search
      final enMercy = await repo.searchVerses(
        query: 'mercy',
        languageCode: 'en',
        maxResults: 15,
      );
      expect(enMercy.totalMatches, greaterThan(15));
      expect(enMercy.hits.length, 15);
      expect(enMercy.hits.first.matchedInArabic, isFalse);

      // Arabic diacritic-free search matching Surah An-Nur 24:35
      final arLight = await repo.searchVerses(
        query: 'الله نور',
        languageCode: 'ar',
      );
      expect(
        arLight.hits.any((h) => h.surahNumber == 24 && h.ayahNumber == 35),
        isTrue,
      );
      expect(arLight.hits.first.matchedInArabic, isTrue);
    });
  });

  group('QuranReaderSettings translationFontSize migration', () {
    test('defaults translationFontSize when reading legacy JSON without field',
        () {
      final restored = QuranReaderSettings.fromJson(const {
        'arabicFontSize': 28.0,
        'showTranslation': true,
      });

      expect(restored.arabicFontSize, 28.0);
      expect(
        restored.translationFontSize,
        QuranReaderConfig.defaultTranslationFontSize,
      );
      expect(restored.showTranslation, isTrue);
    });

    test('clamps out-of-range translationFontSize values safely', () {
      final tooSmall = QuranReaderSettings.fromJson(const {
        'arabicFontSize': 26.0,
        'translationFontSize': 5.0,
        'showTranslation': false,
      });
      final tooLarge = QuranReaderSettings.fromJson(const {
        'arabicFontSize': 26.0,
        'translationFontSize': 99.0,
        'showTranslation': false,
      });

      expect(
        tooSmall.translationFontSize,
        QuranReaderConfig.minTranslationFontSize,
      );
      expect(
        tooLarge.translationFontSize,
        QuranReaderConfig.maxTranslationFontSize,
      );
    });
  });
}
