import 'package:equatable/equatable.dart';

/// Ordered 7-module beginner ElifBa curriculum leading from letter recognition
/// to foundational Qur'an reading readiness.
enum ElifbaModuleId {
  letters,
  forms,
  harakat,
  tanwin,
  sukunShaddah,
  madd,
  reading;

  static ElifbaModuleId? tryParse(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    for (final value in ElifbaModuleId.values) {
      if (value.name == raw.trim()) {
        return value;
      }
    }
    return null;
  }
}

/// Canonical 28 letters of the Arabic Qur'anic alphabet in traditional order.
enum ElifbaLetterId {
  alif,
  ba,
  ta,
  tha,
  jim,
  ha,
  kha,
  dal,
  dhal,
  ra,
  zay,
  sin,
  shin,
  sad,
  dad,
  tta,
  zza,
  ayn,
  ghayn,
  fa,
  qaf,
  kaf,
  lam,
  mim,
  nun,
  hah,
  waw,
  ya,
}

/// Visual layout mode for each ElifBa lesson screen.
enum ElifbaLessonKind {
  alphabetGrid,
  similarLetters,
  articulationGroups,
  positionalTable,
  nonConnectors,
  trickyShapes,
  symbolExamples,
  contrastPairs,
  wordBreakdown,
}

/// A single Arabic alphabet letter with its four contextual written forms,
/// foundational pronunciation traits, and a future-ready [audioAssetKey].
class ElifbaLetter extends Equatable {
  final ElifbaLetterId id;
  final String isolated;
  final String initial;
  final String medial;
  final String finalForm;
  final bool connectsAfter;
  final bool isHeavy;
  final bool isInterdental;
  final bool isThroat;
  final String fathaSyllable;
  final String kasraSyllable;
  final String dammaSyllable;
  final String audioAssetKey;

  const ElifbaLetter({
    required this.id,
    required this.isolated,
    required this.initial,
    required this.medial,
    required this.finalForm,
    this.connectsAfter = true,
    this.isHeavy = false,
    this.isInterdental = false,
    this.isThroat = false,
    required this.fathaSyllable,
    required this.kasraSyllable,
    required this.dammaSyllable,
    required this.audioAssetKey,
  });

  @override
  List<Object?> get props => [
        id,
        isolated,
        initial,
        medial,
        finalForm,
        connectsAfter,
        isHeavy,
        isInterdental,
        isThroat,
        fathaSyllable,
        kasraSyllable,
        dammaSyllable,
        audioAssetKey,
      ];
}

/// Side-by-side group of visually similar letters distinguished by dots.
class ElifbaComparisonGroup extends Equatable {
  final String id;
  final List<ElifbaLetterId> letters;

  const ElifbaComparisonGroup({
    required this.id,
    required this.letters,
  });

  @override
  List<Object?> get props => [id, letters];
}

/// A single Arabic reading example with optional syllable decomposition and
/// locale-appropriate phonetic reading guides (Latin guides for TR/EN; Arabic
/// breakdown for AR).
class ElifbaExampleItem extends Equatable {
  final String arabic;
  final String? syllables;
  final String readingTr;
  final String readingEn;
  final String? contrastArabic;
  final String? contrastReadingTr;
  final String? contrastReadingEn;
  final String audioAssetKey;

  const ElifbaExampleItem({
    required this.arabic,
    this.syllables,
    required this.readingTr,
    required this.readingEn,
    this.contrastArabic,
    this.contrastReadingTr,
    this.contrastReadingEn,
    required this.audioAssetKey,
  });

  @override
  List<Object?> get props => [
        arabic,
        syllables,
        readingTr,
        readingEn,
        contrastArabic,
        contrastReadingTr,
        contrastReadingEn,
        audioAssetKey,
      ];
}

/// One structured step within an ElifBa learning module.
class ElifbaLesson extends Equatable {
  final String id;
  final ElifbaModuleId moduleId;
  final ElifbaLessonKind kind;
  final String? featuredSymbol;
  final List<ElifbaLetterId> focusLetters;
  final List<ElifbaComparisonGroup> comparisonGroups;
  final List<ElifbaExampleItem> examples;

  const ElifbaLesson({
    required this.id,
    required this.moduleId,
    required this.kind,
    this.featuredSymbol,
    this.focusLetters = const [],
    this.comparisonGroups = const [],
    this.examples = const [],
  });

  @override
  List<Object?> get props => [
        id,
        moduleId,
        kind,
        featuredSymbol,
        focusLetters,
        comparisonGroups,
        examples,
      ];
}

/// A curriculum chapter grouping lessons and an optional interactive practice.
class ElifbaModule extends Equatable {
  final ElifbaModuleId id;
  final int order;
  final String symbolPreview;
  final List<ElifbaLesson> lessons;

  const ElifbaModule({
    required this.id,
    required this.order,
    required this.symbolPreview,
    required this.lessons,
  });

  @override
  List<Object?> get props => [id, order, symbolPreview, lessons];
}

/// Question pattern used to render localized prompts cleanly in TR, EN, and AR.
enum ElifbaPracticePromptKind {
  identifyLetterByName,
  identifyLetterBySound,
  identifyLetterFromForm,
  identifyNonConnector,
  readVoweledArabic,
  identifyMarkInArabic,
  buildWordFromParts,
}

/// Position label for form-recognition practice prompts.
enum ElifbaLetterPosition {
  initial,
  medial,
  finalForm,
}

/// One selectable answer choice inside an ElifBa practice item.
class ElifbaPracticeOption extends Equatable {
  final String id;
  final String? arabicText;
  final ElifbaLetterId? letterId;
  final String? readingTr;
  final String? readingEn;
  final String? labelKey;

  const ElifbaPracticeOption({
    required this.id,
    this.arabicText,
    this.letterId,
    this.readingTr,
    this.readingEn,
    this.labelKey,
  });

  @override
  List<Object?> get props => [
        id,
        arabicText,
        letterId,
        readingTr,
        readingEn,
        labelKey,
      ];
}

/// One gentle, low-pressure interactive practice item with immediate feedback.
class ElifbaPracticeQuestion extends Equatable {
  final String id;
  final ElifbaModuleId moduleId;
  final ElifbaPracticePromptKind promptKind;
  final String? promptArabic;
  final ElifbaLetterId? targetLetterId;
  final ElifbaLetterPosition? targetPosition;
  final List<ElifbaPracticeOption> options;
  final String correctOptionId;
  final String? audioAssetKey;

  const ElifbaPracticeQuestion({
    required this.id,
    required this.moduleId,
    required this.promptKind,
    this.promptArabic,
    this.targetLetterId,
    this.targetPosition,
    required this.options,
    required this.correctOptionId,
    this.audioAssetKey,
  });

  @override
  List<Object?> get props => [
        id,
        moduleId,
        promptKind,
        promptArabic,
        targetLetterId,
        targetPosition,
        options,
        correctOptionId,
        audioAssetKey,
      ];
}

/// Local-only snapshot of a learner's ElifBa progress persisted on device.
class ElifbaProgress extends Equatable {
  final Set<String> completedLessonIds;
  final Set<ElifbaModuleId> completedPracticeModules;
  final Map<ElifbaModuleId, int> practiceBestScores;
  final ElifbaModuleId? lastModuleId;
  final String? lastLessonId;

  const ElifbaProgress({
    this.completedLessonIds = const {},
    this.completedPracticeModules = const {},
    this.practiceBestScores = const {},
    this.lastModuleId,
    this.lastLessonId,
  });

  bool isLessonCompleted(String lessonId) =>
      completedLessonIds.contains(lessonId);

  bool isPracticeCompleted(ElifbaModuleId moduleId) =>
      completedPracticeModules.contains(moduleId);

  bool get hasAnyProgress =>
      completedLessonIds.isNotEmpty ||
      completedPracticeModules.isNotEmpty ||
      lastModuleId != null;

  ElifbaProgress copyWith({
    Set<String>? completedLessonIds,
    Set<ElifbaModuleId>? completedPracticeModules,
    Map<ElifbaModuleId, int>? practiceBestScores,
    ElifbaModuleId? Function()? lastModuleId,
    String? Function()? lastLessonId,
  }) {
    return ElifbaProgress(
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      completedPracticeModules:
          completedPracticeModules ?? this.completedPracticeModules,
      practiceBestScores: practiceBestScores ?? this.practiceBestScores,
      lastModuleId: lastModuleId != null ? lastModuleId() : this.lastModuleId,
      lastLessonId: lastLessonId != null ? lastLessonId() : this.lastLessonId,
    );
  }

  Map<String, dynamic> toJson() {
    final sortedLessons = completedLessonIds.toList()..sort();
    final sortedPractices =
        completedPracticeModules.map((m) => m.name).toList()..sort();
    final scores = <String, int>{
      for (final entry in practiceBestScores.entries)
        entry.key.name: entry.value,
    };

    return {
      'v': 1,
      'completedLessons': sortedLessons,
      'completedPractices': sortedPractices,
      'practiceBestScores': scores,
      if (lastModuleId != null) 'lastModuleId': lastModuleId!.name,
      if (lastLessonId != null) 'lastLessonId': lastLessonId,
    };
  }

  factory ElifbaProgress.fromJson(Map<String, dynamic> json) {
    final lessons = <String>{};
    final rawLessons = json['completedLessons'];
    if (rawLessons is List) {
      for (final item in rawLessons) {
        if (item is String && item.trim().isNotEmpty) {
          lessons.add(item.trim());
        }
      }
    }

    final practices = <ElifbaModuleId>{};
    final rawPractices = json['completedPractices'];
    if (rawPractices is List) {
      for (final item in rawPractices) {
        final module = ElifbaModuleId.tryParse(item as String?);
        if (module != null) {
          practices.add(module);
        }
      }
    }

    final scores = <ElifbaModuleId, int>{};
    final rawScores = json['practiceBestScores'];
    if (rawScores is Map) {
      for (final entry in rawScores.entries) {
        final module = ElifbaModuleId.tryParse(entry.key.toString());
        final value = entry.value;
        if (module != null && value is int && value >= 0) {
          scores[module] = value;
        }
      }
    }

    final lastModule = ElifbaModuleId.tryParse(json['lastModuleId'] as String?);
    final rawLastLesson = json['lastLessonId'];
    final lastLesson =
        rawLastLesson is String && rawLastLesson.trim().isNotEmpty
            ? rawLastLesson.trim()
            : null;

    return ElifbaProgress(
      completedLessonIds: Set.unmodifiable(lessons),
      completedPracticeModules: Set.unmodifiable(practices),
      practiceBestScores: Map.unmodifiable(scores),
      lastModuleId: lastModule,
      lastLessonId: lastLesson,
    );
  }

  @override
  List<Object?> get props => [
        completedLessonIds,
        completedPracticeModules,
        practiceBestScores,
        lastModuleId,
        lastLessonId,
      ];
}
