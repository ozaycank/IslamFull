import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/services/quran_search_service.dart';
import '../../infrastructure/quran_search_repository.dart';

typedef QuranVerseSearchParams = ({
  String query,
  String languageCode,
});

final quranSearchRepositoryProvider = Provider<QuranSearchRepository>(
  (ref) => AssetQuranSearchRepository(),
);

final quranVerseSearchProvider =
    FutureProvider.family<QuranVerseSearchResponse, QuranVerseSearchParams>(
  (ref, params) async {
    final trimmed = params.query.trim();
    if (trimmed.isEmpty) {
      return QuranVerseSearchResponse.empty;
    }

    final repository = ref.watch(quranSearchRepositoryProvider);
    return repository.searchVerses(
      query: trimmed,
      languageCode: params.languageCode,
    );
  },
);
