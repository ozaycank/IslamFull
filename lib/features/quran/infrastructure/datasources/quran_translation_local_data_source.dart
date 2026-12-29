import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/quran_translation.dart';
import '../models/quran_translation_model.dart';

abstract class QuranTranslationLocalDataSource {
  Future<List<QuranTranslation>> getTranslationsForSurah(
    int surahNumber,
    String languageCode,
  );
}

@LazySingleton(as: QuranTranslationLocalDataSource)
class QuranTranslationLocalDataSourceImpl
    implements QuranTranslationLocalDataSource {
  final Map<String, Map<int, List<QuranTranslation>>> _cachedByLanguage = {};

  @override
  Future<List<QuranTranslation>> getTranslationsForSurah(
    int surahNumber,
    String languageCode,
  ) async {
    try {
      final bySurah = await _loadLanguageTranslations(languageCode);
      final validTranslations = bySurah[surahNumber];

      if (validTranslations == null || validTranslations.isEmpty) {
        throw Exception('No valid translations found for surah.');
      }

      return validTranslations;
    } catch (e) {
      throw Exception('Failed to load or parse local translation file: $e');
    }
  }

  Future<Map<int, List<QuranTranslation>>> _loadLanguageTranslations(
    String languageCode,
  ) async {
    final cached = _cachedByLanguage[languageCode];
    if (cached != null) {
      return cached;
    }

    final translationPath =
        'assets/data/quran/translations/$languageCode/translation.json';
    final jsonString = await rootBundle.loadString(translationPath);
    final dynamic jsonMap = json.decode(jsonString);

    List<dynamic> jsonList;

    if (jsonMap is Map<String, dynamic>) {
      if (jsonMap.containsKey('quran')) {
        jsonList = jsonMap['quran'] as List<dynamic>;
      } else if (jsonMap.containsKey('data')) {
        jsonList = jsonMap['data'] as List<dynamic>;
      } else if (jsonMap.containsKey('verses')) {
        jsonList = jsonMap['verses'] as List<dynamic>;
      } else {
        throw Exception('Invalid translation JSON Object structure.');
      }
    } else if (jsonMap is List) {
      jsonList = jsonMap;
    } else {
      throw Exception('Invalid translation JSON structure.');
    }

    final grouped = <int, List<QuranTranslation>>{};
    final seenBySurah = <int, Set<int>>{};

    for (final item in jsonList) {
      try {
        if (item is Map<String, dynamic>) {
          final t = QuranTranslationModel.fromJson(item).toDomain();
          if (t.surahNumber > 0 && t.ayahNumber > 0) {
            final seen = seenBySurah.putIfAbsent(t.surahNumber, () => <int>{});
            if (seen.add(t.ayahNumber)) {
              grouped
                  .putIfAbsent(t.surahNumber, () => <QuranTranslation>[])
                  .add(t);
            }
          }
        }
      } catch (_) {
        // Safely skip malformed items.
      }
    }

    final unmodifiable = <int, List<QuranTranslation>>{
      for (final entry in grouped.entries)
        entry.key: List<QuranTranslation>.unmodifiable(entry.value),
    };

    _cachedByLanguage[languageCode] = unmodifiable;
    return unmodifiable;
  }
}
