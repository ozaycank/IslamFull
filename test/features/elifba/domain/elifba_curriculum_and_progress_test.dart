import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/elifba/application/elifba_progress_provider.dart';
import 'package:islamfull/features/elifba/domain/elifba_audio_service.dart';
import 'package:islamfull/features/elifba/domain/elifba_curriculum.dart';
import 'package:islamfull/features/elifba/domain/elifba_models.dart';
import 'package:islamfull/features/elifba/presentation/utils/elifba_localizer.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _InMemorySecureStorage extends SecureStorageService {
  final Map<String, String> values = {};

  @override
  Future<void> write({required String key, required String value}) async {
    values[key] = value;
  }

  @override
  Future<String?> read({required String key}) async => values[key];

  @override
  Future<void> delete({required String key}) async {
    values.remove(key);
  }
}

void main() {
  group('ElifbaCurriculum pedagogical & structural integrity', () {
    test('contains exactly 28 canonical unique Arabic letters and sound groups',
        () {
      expect(ElifbaCurriculum.letters, hasLength(28));
      expect(
        ElifbaCurriculum.letters.map((l) => l.id).toSet(),
        hasLength(28),
      );

      final nonConnectors = ElifbaCurriculum.letters
          .where((l) => !l.connectsAfter)
          .map((l) => l.id)
          .toSet();
      expect(nonConnectors, const {
        ElifbaLetterId.alif,
        ElifbaLetterId.dal,
        ElifbaLetterId.dhal,
        ElifbaLetterId.ra,
        ElifbaLetterId.zay,
        ElifbaLetterId.waw,
      });

      final heavyLetters = ElifbaCurriculum.letters
          .where((l) => l.isHeavy)
          .map((l) => l.id)
          .toSet();
      expect(heavyLetters, const {
        ElifbaLetterId.kha,
        ElifbaLetterId.sad,
        ElifbaLetterId.dad,
        ElifbaLetterId.ghayn,
        ElifbaLetterId.tta,
        ElifbaLetterId.qaf,
        ElifbaLetterId.zza,
      });

      final interdentals = ElifbaCurriculum.letters
          .where((l) => l.isInterdental)
          .map((l) => l.id)
          .toSet();
      expect(interdentals, const {
        ElifbaLetterId.tha,
        ElifbaLetterId.dhal,
        ElifbaLetterId.zza,
      });

      for (final letter in ElifbaCurriculum.letters) {
        expect(letter.isolated.trim(), isNotEmpty);
        expect(letter.initial.trim(), isNotEmpty);
        expect(letter.medial.trim(), isNotEmpty);
        expect(letter.finalForm.trim(), isNotEmpty);
        expect(letter.audioAssetKey, startsWith('elifba/letter/'));
      }
    });

    test('contains 7 ordered modules, 21 unique lessons, and valid practice sets',
        () {
      expect(ElifbaCurriculum.modules, hasLength(7));
      expect(ElifbaCurriculum.allLessons, hasLength(21));
      expect(
        ElifbaCurriculum.allLessons.map((l) => l.id).toSet(),
        hasLength(21),
      );

      for (var i = 0; i < ElifbaCurriculum.modules.length; i++) {
        final module = ElifbaCurriculum.modules[i];
        expect(module.order, i + 1);
        expect(module.lessons, isNotEmpty);

        final questions = ElifbaCurriculum.practiceFor(module.id);
        expect(questions, hasLength(5));
        for (final q in questions) {
          final optionIds = q.options.map((o) => o.id).toSet();
          expect(optionIds, hasLength(q.options.length));
          expect(optionIds.contains(q.correctOptionId), isTrue);
        }
      }
    });

    test('resolves all letters, modules, lessons, and practice prompts in TR, EN, AR',
        () async {
      for (final locale in const [Locale('tr'), Locale('en'), Locale('ar')]) {
        final l10n = await AppLocalizations.delegate.load(locale);
        for (final letter in ElifbaCurriculum.letters) {
          expect(ElifbaLocalizer.letterName(letter.id, l10n), isNotEmpty);
          expect(ElifbaLocalizer.letterSoundClue(letter.id, l10n), isNotEmpty);
        }
        for (final module in ElifbaCurriculum.modules) {
          expect(ElifbaLocalizer.moduleTitle(module.id, l10n), isNotEmpty);
          expect(ElifbaLocalizer.moduleSubtitle(module.id, l10n), isNotEmpty);
          for (final lesson in module.lessons) {
            expect(ElifbaLocalizer.lessonTitle(lesson.id, l10n), isNotEmpty);
            expect(
              ElifbaLocalizer.lessonExplanation(lesson.id, l10n),
              isNotEmpty,
            );
            expect(ElifbaLocalizer.lessonTip(lesson.id, l10n), isNotEmpty);
          }
          for (final q in ElifbaCurriculum.practiceFor(module.id)) {
            expect(ElifbaLocalizer.practicePrompt(q, l10n), isNotEmpty);
          }
        }
      }
    });

    test('default audio service is safely unavailable without throwing',
        () async {
      const audio = UnavailableElifbaAudioService();
      expect(audio.isAvailable, isFalse);
      await audio.play('elifba/letter/alif');
      await audio.stop();
    });
  });

  group('ElifbaProgressNotifier persistence', () {
    late _InMemorySecureStorage storage;

    setUp(() async {
      await getIt.reset();
      storage = _InMemorySecureStorage();
      getIt.registerSingleton<SecureStorageService>(storage);
    });

    tearDown(() async {
      await getIt.reset();
    });

    test(
        'persists completed lessons, last visit, practice score across restarts and resets cleanly when consent is granted',
        () async {
      await storage.setReligiousProgressConsent(true);

      final container1 = ProviderContainer();
      addTearDown(container1.dispose);

      container1.listen(elifbaProgressProvider, (_, __) {});
      await pumpEventQueue();

      final notifier1 = container1.read(elifbaProgressProvider.notifier);
      await notifier1.recordVisit(
        moduleId: ElifbaModuleId.letters,
        lessonId: 'letters_alphabet',
      );
      await notifier1.setLessonCompleted(
        moduleId: ElifbaModuleId.letters,
        lessonId: 'letters_alphabet',
        completed: true,
      );
      await notifier1.recordPracticeCompletion(
        moduleId: ElifbaModuleId.letters,
        score: 4,
      );

      expect(
        storage.values[SecureStorageService.keyElifbaProgress],
        isNotNull,
      );

      // Simulate app restart with a fresh ProviderContainer over same storage
      final container2 = ProviderContainer();
      addTearDown(container2.dispose);

      container2.listen(elifbaProgressProvider, (_, __) {});
      await pumpEventQueue();

      final restored = container2.read(elifbaProgressProvider);
      expect(restored.isLoading, isFalse);
      expect(restored.progress.isLessonCompleted('letters_alphabet'), isTrue);
      expect(
        restored.progress.isPracticeCompleted(ElifbaModuleId.letters),
        isTrue,
      );
      expect(restored.progress.practiceBestScores[ElifbaModuleId.letters], 4);
      expect(restored.continueLesson.id, 'letters_similar_groups');

      // Reset clears local progress cleanly
      await container2.read(elifbaProgressProvider.notifier).resetProgress();
      expect(
        container2.read(elifbaProgressProvider).progress.hasAnyProgress,
        isFalse,
      );
      expect(storage.values[SecureStorageService.keyElifbaProgress], isNull);
    });

    test(
        'keeps ElifBa usable in session without writing to disk when consent is not granted',
        () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.listen(elifbaProgressProvider, (_, __) {});
      await pumpEventQueue();

      final notifier = container.read(elifbaProgressProvider.notifier);
      await notifier.setLessonCompleted(
        moduleId: ElifbaModuleId.letters,
        lessonId: 'letters_alphabet',
        completed: true,
      );

      expect(
        container
            .read(elifbaProgressProvider)
            .progress
            .isLessonCompleted('letters_alphabet'),
        isTrue,
      );
      expect(storage.values[SecureStorageService.keyElifbaProgress], isNull);
    });

    test('recovers safely when stored ElifBa JSON is corrupted', () async {
      await storage.setReligiousProgressConsent(true);
      storage.values[SecureStorageService.keyElifbaProgress] = '{corrupted';

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.listen(elifbaProgressProvider, (_, __) {});
      await pumpEventQueue();

      final state = container.read(elifbaProgressProvider);
      expect(state.isLoading, isFalse);
      expect(state.progress.hasAnyProgress, isFalse);
    });
  });
}
