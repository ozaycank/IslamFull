import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/services/quran_search_service.dart';
import 'models/quran_translation_model.dart';

abstract class QuranSearchRepository {
  Future<QuranVerseSearchResponse> searchVerses({
    required String query,
    required String languageCode,
    int maxResults = QuranSearchService.defaultMaxResults,
  });
}

class _RawArabicVerse {
  final int surahNumber;
  final int ayahNumber;
  final String text;
  final String normalized;

  const _RawArabicVerse({
    required this.surahNumber,
    required this.ayahNumber,
    required this.text,
    required this.normalized,
  });
}

/// Offline asset-backed 6,236-verse search index cached once per language in memory.
class AssetQuranSearchRepository implements QuranSearchRepository {
  final AssetBundle _bundle;

  List<_RawArabicVerse>? _arabicVerses;
  final Map<String, List<QuranSearchCorpusEntry>> _corpusByLanguage = {};

  AssetQuranSearchRepository({AssetBundle? bundle})
      : _bundle = bundle ?? rootBundle;

  @override
  Future<QuranVerseSearchResponse> searchVerses({
    required String query,
    required String languageCode,
    int maxResults = QuranSearchService.defaultMaxResults,
  }) async {
    final normalizedLang = languageCode.split('_').first.toLowerCase();
    final corpus = await _loadCorpus(normalizedLang);

    return QuranSearchService.search(
      query: query,
      corpus: corpus,
      maxResults: maxResults,
    );
  }

  Future<List<QuranSearchCorpusEntry>> _loadCorpus(String languageCode) async {
    final cached = _corpusByLanguage[languageCode];
    if (cached != null) {
      return cached;
    }

    final arabicVerses = await _loadArabicVerses();
    final translationsByKey = languageCode == 'ar'
        ? const <int, String>{}
        : await _loadTranslationsMap(languageCode);

    final corpus = List<QuranSearchCorpusEntry>.unmodifiable(
      arabicVerses.map((verse) {
        final translation =
            translationsByKey[_verseKey(verse.surahNumber, verse.ayahNumber)];
        return QuranSearchCorpusEntry(
          surahNumber: verse.surahNumber,
          ayahNumber: verse.ayahNumber,
          arabicText: verse.text,
          normalizedArabic: verse.normalized,
          translationText: translation,
          normalizedTranslation: translation == null
              ? ''
              : QuranSearchService.normalizeLatin(translation),
        );
      }),
    );

    _corpusByLanguage[languageCode] = corpus;
    return corpus;
  }

  Future<List<_RawArabicVerse>> _loadArabicVerses() async {
    final cached = _arabicVerses;
    if (cached != null) {
      return cached;
    }

    final raw = await _bundle.loadString('assets/data/quran/quran.json');
    final decoded = json.decode(raw);

    List<dynamic> surahList = const [];
    if (decoded is Map<String, dynamic>) {
      if (decoded.containsKey('data')) {
        final dataObj = decoded['data'];
        if (dataObj is Map && dataObj.containsKey('surahs')) {
          surahList = dataObj['surahs'] as List<dynamic>;
        } else if (dataObj is List) {
          surahList = dataObj;
        }
      } else if (decoded.containsKey('surahs')) {
        surahList = decoded['surahs'] as List<dynamic>;
      }
    } else if (decoded is List) {
      surahList = decoded;
    }

    final verses = <_RawArabicVerse>[];
    for (final surahNode in surahList) {
      if (surahNode is! Map) {
        continue;
      }
      final surahNumber = (surahNode['number'] ?? surahNode['id']) as int? ?? 0;
      final ayahs = surahNode['ayahs'];
      if (surahNumber <= 0 || ayahs is! List) {
        continue;
      }

      for (final ayahNode in ayahs) {
        if (ayahNode is! Map) {
          continue;
        }
        final ayahNumber = ayahNode['numberInSurah'] as int? ?? 0;
        final text = (ayahNode['text'] as String? ?? '').trim();
        if (ayahNumber <= 0 || text.isEmpty) {
          continue;
        }
        verses.add(
          _RawArabicVerse(
            surahNumber: surahNumber,
            ayahNumber: ayahNumber,
            text: text,
            normalized: QuranSearchService.normalizeArabic(text),
          ),
        );
      }
    }

    _arabicVerses = List<_RawArabicVerse>.unmodifiable(verses);
    return _arabicVerses!;
  }

  Future<Map<int, String>> _loadTranslationsMap(String languageCode) async {
    final effectiveLang = languageCode == 'tr' ? 'tr' : 'en';
    final path =
        'assets/data/quran/translations/$effectiveLang/translation.json';

    try {
      final raw = await _bundle.loadString(path);
      final decoded = json.decode(raw);

      List<dynamic> items = const [];
      if (decoded is Map<String, dynamic>) {
        if (decoded.containsKey('quran')) {
          items = decoded['quran'] as List<dynamic>;
        } else if (decoded.containsKey('data')) {
          items = decoded['data'] as List<dynamic>;
        } else if (decoded.containsKey('verses')) {
          items = decoded['verses'] as List<dynamic>;
        }
      } else if (decoded is List) {
        items = decoded;
      }

      final map = <int, String>{};
      for (final item in items) {
        if (item is! Map<String, dynamic>) {
          continue;
        }
        try {
          final parsed = QuranTranslationModel.fromJson(item).toDomain();
          if (parsed.surahNumber > 0 && parsed.ayahNumber > 0) {
            map.putIfAbsent(
              _verseKey(parsed.surahNumber, parsed.ayahNumber),
              () => parsed.text,
            );
          }
        } catch (_) {
          // Skip malformed entries safely.
        }
      }
      return map;
    } catch (_) {
      return const <int, String>{};
    }
  }

  static int _verseKey(int surahNumber, int ayahNumber) =>
      surahNumber * 1000 + ayahNumber;
}
