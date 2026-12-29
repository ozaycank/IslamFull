import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/elifba_audio_service.dart';
import '../domain/elifba_curriculum.dart';
import '../domain/elifba_models.dart';

class ElifbaProgressState {
  final bool isLoading;
  final ElifbaProgress progress;

  const ElifbaProgressState({
    this.isLoading = true,
    this.progress = const ElifbaProgress(),
  });

  int get totalLessons => ElifbaCurriculum.allLessons.length;

  int get completedLessonsCount => ElifbaCurriculum.allLessons
      .where((lesson) => progress.isLessonCompleted(lesson.id))
      .length;

  int completedLessonsInModule(ElifbaModuleId moduleId) {
    final module = ElifbaCurriculum.moduleOf(moduleId);
    return module.lessons
        .where((lesson) => progress.isLessonCompleted(lesson.id))
        .length;
  }

  bool isModuleCompleted(ElifbaModuleId moduleId) {
    final module = ElifbaCurriculum.moduleOf(moduleId);
    return module.lessons.every(
      (lesson) => progress.isLessonCompleted(lesson.id),
    );
  }

  double get overallRatio =>
      totalLessons > 0 ? completedLessonsCount / totalLessons : 0.0;

  /// Resolves the best lesson to continue from:
  /// 1. Last visited lesson if it is not yet completed,
  /// 2. Otherwise the first incomplete lesson across the 7-module sequence,
  /// 3. Otherwise the last visited lesson (or first lesson if all done).
  ElifbaLesson get continueLesson {
    final lastId = progress.lastLessonId;
    if (lastId != null) {
      final last = ElifbaCurriculum.findLessonById(lastId);
      if (last != null && !progress.isLessonCompleted(last.id)) {
        return last;
      }
    }

    for (final lesson in ElifbaCurriculum.allLessons) {
      if (!progress.isLessonCompleted(lesson.id)) {
        return lesson;
      }
    }

    if (lastId != null) {
      final last = ElifbaCurriculum.findLessonById(lastId);
      if (last != null) {
        return last;
      }
    }

    return ElifbaCurriculum.allLessons.first;
  }

  ElifbaProgressState copyWith({
    bool? isLoading,
    ElifbaProgress? progress,
  }) {
    return ElifbaProgressState(
      isLoading: isLoading ?? this.isLoading,
      progress: progress ?? this.progress,
    );
  }
}

final elifbaAudioServiceProvider = Provider<ElifbaAudioService>(
  (ref) => const UnavailableElifbaAudioService(),
);

final elifbaProgressProvider =
    NotifierProvider<ElifbaProgressNotifier, ElifbaProgressState>(
  ElifbaProgressNotifier.new,
);

class ElifbaProgressNotifier extends Notifier<ElifbaProgressState> {
  SecureStorageService get _storage => getIt<SecureStorageService>();

  Future<void> _writeTail = Future<void>.value();

  @override
  ElifbaProgressState build() {
    Future.microtask(_load);
    return const ElifbaProgressState();
  }

  Future<void> _load() async {
    try {
      final raw = await _storage.getElifbaProgress();
      if (raw == null || raw.trim().isEmpty) {
        state = const ElifbaProgressState(isLoading: false);
        return;
      }

      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        state = const ElifbaProgressState(isLoading: false);
        return;
      }

      state = ElifbaProgressState(
        isLoading: false,
        progress: ElifbaProgress.fromJson(decoded),
      );
    } catch (_) {
      state = const ElifbaProgressState(isLoading: false);
    }
  }

  Future<void> recordVisit({
    required ElifbaModuleId moduleId,
    required String lessonId,
  }) async {
    if (state.progress.lastModuleId == moduleId &&
        state.progress.lastLessonId == lessonId) {
      return;
    }

    final updated = state.progress.copyWith(
      lastModuleId: () => moduleId,
      lastLessonId: () => lessonId,
    );
    state = state.copyWith(isLoading: false, progress: updated);
    await _persist(updated);
  }

  Future<void> setLessonCompleted({
    required ElifbaModuleId moduleId,
    required String lessonId,
    required bool completed,
  }) async {
    final nextSet = Set<String>.from(state.progress.completedLessonIds);
    if (completed) {
      nextSet.add(lessonId);
    } else {
      nextSet.remove(lessonId);
    }

    final updated = state.progress.copyWith(
      completedLessonIds: Set.unmodifiable(nextSet),
      lastModuleId: () => moduleId,
      lastLessonId: () => lessonId,
    );
    state = state.copyWith(isLoading: false, progress: updated);
    await _persist(updated);
  }

  Future<void> recordPracticeCompletion({
    required ElifbaModuleId moduleId,
    required int score,
  }) async {
    final nextCompleted = Set<ElifbaModuleId>.from(
      state.progress.completedPracticeModules,
    )..add(moduleId);

    final nextScores = Map<ElifbaModuleId, int>.from(
      state.progress.practiceBestScores,
    );
    final previousBest = nextScores[moduleId] ?? 0;
    if (score >= previousBest) {
      nextScores[moduleId] = score;
    }

    final updated = state.progress.copyWith(
      completedPracticeModules: Set.unmodifiable(nextCompleted),
      practiceBestScores: Map.unmodifiable(nextScores),
      lastModuleId: () => moduleId,
    );
    state = state.copyWith(isLoading: false, progress: updated);
    await _persist(updated);
  }

  Future<void> resetProgress() async {
    const empty = ElifbaProgress();
    state = const ElifbaProgressState(
      isLoading: false,
      progress: empty,
    );
    await _enqueueWrite(() => _storage.deleteElifbaProgress());
  }

  Future<void> _persist(ElifbaProgress progress) {
    final encoded = jsonEncode(progress.toJson());
    return _enqueueWrite(() => _storage.setElifbaProgress(encoded));
  }

  Future<void> _enqueueWrite(Future<void> Function() action) {
    final op = _writeTail.then((_) => action());
    _writeTail = op.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    return op;
  }
}
