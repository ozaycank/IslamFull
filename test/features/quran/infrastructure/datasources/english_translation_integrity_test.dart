import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/quran/infrastructure/datasources/quran_translation_local_data_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('English translation asset has 114 surahs, 6236 ordered verses, and exact parity with Arabic quran.json', () async {
    final translationRaw = await rootBundle.loadString(
      'assets/data/quran/translations/en/translation.json',
    );
    final arabicRaw = await rootBundle.loadString(
      'assets/data/quran/quran.json',
    );
    final turkishRaw = await rootBundle.loadString(
      'assets/data/quran/translations/tr/translation.json',
    );

    final translationMap = jsonDecode(translationRaw) as Map<String, dynamic>;
    final translationItems = translationMap['quran'] as List<dynamic>;

    final turkishMap = jsonDecode(turkishRaw) as Map<String, dynamic>;
    final turkishItems = turkishMap['quran'] as List<dynamic>;

    final arabicMap = jsonDecode(arabicRaw) as Map<String, dynamic>;
    final arabicSurahs =
        (arabicMap['data'] as Map<String, dynamic>)['surahs'] as List<dynamic>;

    final expectedKeys = <(int, int)>[];
    for (final surahObj in arabicSurahs) {
      final surah = surahObj as Map<String, dynamic>;
      final surahNumber = (surah['number'] as num).toInt();
      final ayahs = surah['ayahs'] as List<dynamic>;
      for (final ayahObj in ayahs) {
        final ayah = ayahObj as Map<String, dynamic>;
        final ayahNumber = (ayah['numberInSurah'] as num).toInt();
        expectedKeys.add((surahNumber, ayahNumber));
      }
    }

    final turkishKeys = turkishItems
        .map(
          (item) => (
            ((item as Map<String, dynamic>)['chapter'] as num).toInt(),
            (item['verse'] as num).toInt(),
          ),
        )
        .toList();

    expect(arabicSurahs, hasLength(114));
    expect(expectedKeys, hasLength(6236));
    expect(turkishKeys, equals(expectedKeys));
    expect(translationItems, hasLength(6236));

    final actualKeys = <(int, int)>[];
    final seenKeys = <(int, int)>{};
    final textByKey = <(int, int), String>{};
    final htmlTagPattern = RegExp(r'<[^>]+>');
    final controlCharPattern = RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]');

    for (final rawItem in translationItems) {
      final item = rawItem as Map<String, dynamic>;
      final chapter = (item['chapter'] as num).toInt();
      final verse = (item['verse'] as num).toInt();
      final text = item['text'] as String;

      expect(text.trim(), isNotEmpty, reason: 'Empty text at $chapter:$verse');
      expect(text, equals(text.trim()), reason: 'Whitespace at $chapter:$verse');
      expect(
        htmlTagPattern.hasMatch(text),
        isFalse,
        reason: 'Unexpected HTML tag at $chapter:$verse',
      );
      expect(
        controlCharPattern.hasMatch(text),
        isFalse,
        reason: 'Unexpected control char at $chapter:$verse',
      );
      expect(
        text.contains(r'\'),
        isFalse,
        reason: 'Unexpected backslash escape at $chapter:$verse',
      );
      expect(
        text.contains('\uFFFD'),
        isFalse,
        reason: 'Unexpected replacement char at $chapter:$verse',
      );

      final key = (chapter, verse);
      expect(
        seenKeys.add(key),
        isTrue,
        reason: 'Duplicate key $chapter:$verse',
      );
      actualKeys.add(key);
      textByKey[key] = text;
    }

    expect(actualKeys, equals(expectedKeys));

    // Guard against verse swaps and the typos found in the replaced dataset.
    expect(
      textByKey[(1, 1)],
      'In the name of Allah, the Most Compassionate, the Most Merciful.',
    );
    expect(
      textByKey[(31, 14)],
      'We have enjoined upon man kindness to his parents. '
      'His mother bore him in weakness upon weakness, and his weaning took '
      'place within two years. Be grateful to Me and to your parents. '
      'To Me is the final return.',
    );
    expect(textByKey[(103, 2)], 'man is in utter loss,');
    expect(textByKey[(112, 1)], 'Say, “He is Allah, the One[1];');
    expect(textByKey[(114, 6)], 'from among jinn and mankind[1].”');
  });

  test('QuranTranslationLocalDataSourceImpl loads representative English surahs cleanly', () async {
    final dataSource = QuranTranslationLocalDataSourceImpl();

    final fatiha = await dataSource.getTranslationsForSurah(1, 'en');
    expect(fatiha, hasLength(7));
    expect(fatiha.first.ayahNumber, 1);
    expect(fatiha.last.ayahNumber, 7);

    final luqman = await dataSource.getTranslationsForSurah(31, 'en');
    expect(luqman, hasLength(34));
    expect(
      luqman.firstWhere((e) => e.ayahNumber == 14).text,
      contains('kindness to his parents'),
    );

    final asr = await dataSource.getTranslationsForSurah(103, 'en');
    expect(asr, hasLength(3));
    expect(asr[1].text, 'man is in utter loss,');
  });
}
