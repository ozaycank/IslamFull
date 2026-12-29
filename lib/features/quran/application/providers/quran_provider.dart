import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/injection_container.dart';
import '../../domain/entities/surah.dart';
import '../../domain/errors/quran_failure.dart';
import '../../domain/repositories/quran_repository.dart';
import '../../domain/services/quran_search_service.dart';
import '../states/quran_state.dart';

final quranNotifierProvider =
    NotifierProvider<QuranNotifier, QuranState>(QuranNotifier.new);

class QuranNotifier extends Notifier<QuranState> {
  QuranRepository get _repository => getIt<QuranRepository>();
  List<Surah> _allSurahs = [];
  bool _disposed = false;

  List<Surah> get allSurahs =>
      List<Surah>.unmodifiable(_allSurahs.isEmpty ? state.surahs : _allSurahs);

  @override
  QuranState build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
    });

    Future.microtask(() => _loadSurahs());

    return QuranState.initial();
  }

  Future<void> _loadSurahs() async {
    if (_disposed) {
      return;
    }

    state = state.copyWith(isLoading: true, failure: null);

    try {
      final surahs = await _repository.getSurahs();
      if (_disposed) {
        return;
      }
      _allSurahs = surahs;
      state = state.copyWith(
        isLoading: false,
        surahs: _allSurahs,
      );
    } catch (e) {
      if (_disposed) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        failure: QuranFailure(e.toString(), code: 'quranDataParseFailed'),
      );
    }
  }

  void searchSurahs(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      state = state.copyWith(surahs: _allSurahs, searchQuery: query);
      return;
    }

    final queryLatin = QuranSearchService.normalizeLatin(trimmed);
    final queryArabic = QuranSearchService.containsArabicScript(trimmed)
        ? QuranSearchService.normalizeArabic(trimmed)
        : '';

    final filtered = _allSurahs.where((surah) {
      if (surah.number.toString() == trimmed) {
        return true;
      }
      if (queryArabic.isNotEmpty) {
        return QuranSearchService.normalizeArabic(surah.nameArabic)
            .contains(queryArabic);
      }
      return QuranSearchService.normalizeLatin(surah.nameTransliteration)
              .contains(queryLatin) ||
          QuranSearchService.normalizeLatin(surah.nameEnglish)
              .contains(queryLatin) ||
          QuranSearchService.normalizeLatin(surah.nameTurkish)
              .contains(queryLatin);
    }).toList();

    state = state.copyWith(surahs: filtered, searchQuery: query);
  }
}
