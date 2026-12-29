class QuranVerseReference {
  final int surahNumber;
  final int ayahNumber;

  const QuranVerseReference({
    required this.surahNumber,
    required this.ayahNumber,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuranVerseReference &&
          runtimeType == other.runtimeType &&
          surahNumber == other.surahNumber &&
          ayahNumber == other.ayahNumber;

  @override
  int get hashCode => Object.hash(surahNumber, ayahNumber);
}

class QuranSearchCorpusEntry {
  final int surahNumber;
  final int ayahNumber;
  final String arabicText;
  final String normalizedArabic;
  final String? translationText;
  final String normalizedTranslation;

  const QuranSearchCorpusEntry({
    required this.surahNumber,
    required this.ayahNumber,
    required this.arabicText,
    required this.normalizedArabic,
    required this.translationText,
    required this.normalizedTranslation,
  });
}

class QuranVerseSearchHit {
  final int surahNumber;
  final int ayahNumber;
  final String arabicText;
  final String? translationText;
  final bool matchedInArabic;

  const QuranVerseSearchHit({
    required this.surahNumber,
    required this.ayahNumber,
    required this.arabicText,
    required this.translationText,
    required this.matchedInArabic,
  });
}

class QuranVerseSearchResponse {
  final List<QuranVerseSearchHit> hits;
  final int totalMatches;
  final int maxReturned;

  const QuranVerseSearchResponse({
    required this.hits,
    required this.totalMatches,
    required this.maxReturned,
  });

  static const QuranVerseSearchResponse empty = QuranVerseSearchResponse(
    hits: <QuranVerseSearchHit>[],
    totalMatches: 0,
    maxReturned: QuranSearchService.defaultMaxResults,
  );

  bool get isTruncated => totalMatches > hits.length;
}

/// Pure, offline-first search logic for the 6,236-verse Quran corpus.
class QuranSearchService {
  QuranSearchService._();

  static const int defaultMaxResults = 50;
  static const int minQueryLength = 2;

  static final RegExp _arabicScriptRegex = RegExp(r'[\u0600-\u06FF]');
  static final RegExp _arabicDiacriticsRegex = RegExp(
    r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]',
  );
  static final RegExp _whitespaceRegex = RegExp(r'\s+');
  static final RegExp _verseReferenceRegex = RegExp(
    r'^(\d{1,3})\s*[:./-]\s*(\d{1,3})$',
  );

  static String _toAsciiDigits(String input) {
    final buffer = StringBuffer();
    for (final codeUnit in input.codeUnits) {
      if (codeUnit >= 0x0660 && codeUnit <= 0x0669) {
        buffer.writeCharCode(0x30 + (codeUnit - 0x0660));
      } else if (codeUnit >= 0x06F0 && codeUnit <= 0x06F9) {
        buffer.writeCharCode(0x30 + (codeUnit - 0x06F0));
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  /// Parses direct `surah:ayah` references such as `2:255`, `114/6`, or `٢:٢٥٥`.
  static QuranVerseReference? parseVerseReference(
    String query, {
    Map<int, int>? ayahCountsBySurah,
  }) {
    final normalized = _toAsciiDigits(query.trim());
    final match = _verseReferenceRegex.firstMatch(normalized);
    if (match == null) {
      return null;
    }

    final surahNumber = int.tryParse(match.group(1)!);
    final ayahNumber = int.tryParse(match.group(2)!);
    if (surahNumber == null || ayahNumber == null) {
      return null;
    }

    if (surahNumber < 1 || surahNumber > 114 || ayahNumber < 1) {
      return null;
    }

    final maxAyah = ayahCountsBySurah?[surahNumber];
    if (maxAyah != null && ayahNumber > maxAyah) {
      return null;
    }

    return QuranVerseReference(
      surahNumber: surahNumber,
      ayahNumber: ayahNumber,
    );
  }

  static bool containsArabicScript(String input) {
    return _arabicScriptRegex.hasMatch(input);
  }

  /// Strips Arabic harakat/tashkeel/tatweel and unifies Alef/Ta-Marbuta/Ya
  /// variants so users can search Arabic verses without diacritics.
  static String normalizeArabic(String input) {
    final stripped = input.replaceAll(_arabicDiacriticsRegex, '');
    final buffer = StringBuffer();
    for (final rune in stripped.runes) {
      switch (rune) {
        case 0x0622: // آ
        case 0x0623: // أ
        case 0x0625: // إ
        case 0x0671: // ٱ
          buffer.write('ا');
          break;
        case 0x0629: // ة
          buffer.write('ه');
          break;
        case 0x0649: // ى
        case 0x0626: // ئ
          buffer.write('ي');
          break;
        case 0x0624: // ؤ
          buffer.write('و');
          break;
        default:
          buffer.writeCharCode(rune);
      }
    }
    return buffer.toString().replaceAll(_whitespaceRegex, ' ').trim();
  }

  /// Turkish- and Latin-safe case/diacritic folding so e.g. `sabir` matches
  /// `sabır` and `Ibrahim` matches `İbrahim`.
  static String normalizeLatin(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      switch (rune) {
        case 0x0130: // İ
        case 0x0049: // I
        case 0x0131: // ı
        case 0x00CE: // Î
        case 0x00EE: // î
          buffer.write('i');
          break;
        case 0x00C7: // Ç
        case 0x00E7: // ç
          buffer.write('c');
          break;
        case 0x011E: // Ğ
        case 0x011F: // ğ
          buffer.write('g');
          break;
        case 0x00D6: // Ö
        case 0x00F6: // ö
          buffer.write('o');
          break;
        case 0x015E: // Ş
        case 0x015F: // ş
          buffer.write('s');
          break;
        case 0x00DC: // Ü
        case 0x00FC: // ü
        case 0x00DB: // Û
        case 0x00FB: // û
          buffer.write('u');
          break;
        case 0x00C2: // Â
        case 0x00E2: // â
          buffer.write('a');
          break;
        default:
          buffer.write(String.fromCharCode(rune).toLowerCase());
      }
    }
    return buffer.toString().replaceAll(_whitespaceRegex, ' ').trim();
  }

  static QuranVerseSearchResponse search({
    required String query,
    required List<QuranSearchCorpusEntry> corpus,
    int maxResults = defaultMaxResults,
  }) {
    final trimmed = query.trim();
    if (trimmed.isEmpty || corpus.isEmpty) {
      return QuranVerseSearchResponse(
        hits: const <QuranVerseSearchHit>[],
        totalMatches: 0,
        maxReturned: maxResults,
      );
    }

    final reference = parseVerseReference(trimmed);
    if (reference != null) {
      for (final entry in corpus) {
        if (entry.surahNumber == reference.surahNumber &&
            entry.ayahNumber == reference.ayahNumber) {
          return QuranVerseSearchResponse(
            hits: <QuranVerseSearchHit>[
              QuranVerseSearchHit(
                surahNumber: entry.surahNumber,
                ayahNumber: entry.ayahNumber,
                arabicText: entry.arabicText,
                translationText: entry.translationText,
                matchedInArabic: false,
              ),
            ],
            totalMatches: 1,
            maxReturned: maxResults,
          );
        }
      }
      return QuranVerseSearchResponse(
        hits: const <QuranVerseSearchHit>[],
        totalMatches: 0,
        maxReturned: maxResults,
      );
    }

    if (trimmed.length < minQueryLength) {
      return QuranVerseSearchResponse(
        hits: const <QuranVerseSearchHit>[],
        totalMatches: 0,
        maxReturned: maxResults,
      );
    }

    final searchArabic = containsArabicScript(trimmed);
    final normalizedQuery =
        searchArabic ? normalizeArabic(trimmed) : normalizeLatin(trimmed);

    if (normalizedQuery.length < minQueryLength) {
      return QuranVerseSearchResponse(
        hits: const <QuranVerseSearchHit>[],
        totalMatches: 0,
        maxReturned: maxResults,
      );
    }

    final tokens = normalizedQuery
        .split(' ')
        .where((token) => token.isNotEmpty)
        .toList(growable: false);
    final useTokenFallback = tokens.length > 1;

    final phraseHits = <QuranVerseSearchHit>[];
    final tokenHits = <QuranVerseSearchHit>[];
    var totalMatches = 0;

    for (final entry in corpus) {
      final haystack =
          searchArabic ? entry.normalizedArabic : entry.normalizedTranslation;
      if (haystack.isEmpty) {
        continue;
      }

      if (haystack.contains(normalizedQuery)) {
        totalMatches++;
        if (phraseHits.length < maxResults) {
          phraseHits.add(
            QuranVerseSearchHit(
              surahNumber: entry.surahNumber,
              ayahNumber: entry.ayahNumber,
              arabicText: entry.arabicText,
              translationText: entry.translationText,
              matchedInArabic: searchArabic,
            ),
          );
        }
      } else if (useTokenFallback && tokens.every(haystack.contains)) {
        totalMatches++;
        if (phraseHits.length + tokenHits.length < maxResults) {
          tokenHits.add(
            QuranVerseSearchHit(
              surahNumber: entry.surahNumber,
              ayahNumber: entry.ayahNumber,
              arabicText: entry.arabicText,
              translationText: entry.translationText,
              matchedInArabic: searchArabic,
            ),
          );
        }
      }
    }

    final combined = <QuranVerseSearchHit>[
      ...phraseHits,
      ...tokenHits,
    ];
    final capped = combined.length > maxResults
        ? combined.sublist(0, maxResults)
        : combined;

    return QuranVerseSearchResponse(
      hits: List<QuranVerseSearchHit>.unmodifiable(capped),
      totalMatches: totalMatches,
      maxReturned: maxResults,
    );
  }
}
