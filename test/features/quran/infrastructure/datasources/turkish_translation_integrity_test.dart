import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/quran/infrastructure/datasources/quran_translation_local_data_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Turkish translation asset has 114 surahs, 6236 ordered verses, and exact parity with Arabic quran.json', () async {
    final translationRaw = await rootBundle.loadString(
      'assets/data/quran/translations/tr/translation.json',
    );
    final arabicRaw = await rootBundle.loadString(
      'assets/data/quran/quran.json',
    );

    final translationMap = jsonDecode(translationRaw) as Map<String, dynamic>;
    final translationItems = translationMap['quran'] as List<dynamic>;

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

    expect(arabicSurahs, hasLength(114));
    expect(expectedKeys, hasLength(6236));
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

    // Guard against verse swaps / known upstream typos in representative verses.
    expect(textByKey[(1, 1)], 'Bismillâhirrahmânirrahîm');
    expect(textByKey[(1, 2)], "Hamt, âlemlerin Rabbi olan Allah'a mahsustur.");
    expect(textByKey[(112, 3)], 'Doğurmamıştır, doğurulmamıştır.');
    expect(textByKey[(114, 1)], 'De ki: İnsanların Rabbine sığınırım.');
    expect(textByKey[(114, 3)], 'İnsanların ilahına.');
  });

  test('QuranTranslationLocalDataSourceImpl loads representative Turkish surahs cleanly', () async {
    final dataSource = QuranTranslationLocalDataSourceImpl();

    final fatiha = await dataSource.getTranslationsForSurah(1, 'tr');
    expect(fatiha, hasLength(7));
    expect(fatiha.first.ayahNumber, 1);
    expect(fatiha.last.ayahNumber, 7);

    final yunus = await dataSource.getTranslationsForSurah(10, 'tr');
    expect(yunus, hasLength(109));
    expect(
      yunus.firstWhere((e) => e.ayahNumber == 55).text,
      'Bilesiniz ki, göklerdeki her şey, yerdeki her şey Allah’ındır. '
      'Yine bilesiniz ki, Allah’ın vaadi haktır. Fakat onların çoğu bunu bilmez.',
    );

    final nas = await dataSource.getTranslationsForSurah(114, 'tr');
    expect(nas, hasLength(6));
    expect(nas.first.text, 'De ki: İnsanların Rabbine sığınırım.');
    expect(nas[2].text, 'İnsanların ilahına.');
  });
}
