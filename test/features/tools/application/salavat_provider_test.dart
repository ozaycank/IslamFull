import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/tools/application/salavat_provider.dart';
import 'package:islamfull/features/tools/application/tasbih_provider.dart';

class _InMemorySecureStorage extends SecureStorageService {
  final Map<String, String> values = <String, String>{};
  Completer<void>? readBlocker;

  @override
  Future<void> write({required String key, required String value}) async {
    values[key] = value;
  }

  @override
  Future<String?> read({required String key}) async {
    if (readBlocker != null) {
      await readBlocker!.future;
    }
    return values[key];
  }

  @override
  Future<void> delete({required String key}) async {
    values.remove(key);
  }
}

void main() {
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
    'increments session and permanent lifetime total together and preserves lifetime across session resets',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(salavatNotifierProvider.notifier);
      await notifier.flushPersistence();

      expect(container.read(salavatNotifierProvider).sessionCount, 0);
      expect(container.read(salavatNotifierProvider).lifetimeTotal, 0);

      for (var i = 0; i < 4; i++) {
        notifier.increment();
      }
      await notifier.flushPersistence();

      var state = container.read(salavatNotifierProvider);
      expect(state.sessionCount, 4);
      expect(state.lifetimeTotal, 4);

      // Resetting session MUST clear only sessionCount, NEVER lifetimeTotal.
      notifier.resetSession();
      await notifier.flushPersistence();

      state = container.read(salavatNotifierProvider);
      expect(state.sessionCount, 0);
      expect(state.lifetimeTotal, 4);

      // Counting again keeps incrementing permanent lifetime total seamlessly.
      notifier.increment();
      notifier.increment();
      await notifier.flushPersistence();

      state = container.read(salavatNotifierProvider);
      expect(state.sessionCount, 2);
      expect(state.lifetimeTotal, 6);
    },
  );

  test(
    'persists permanent lifetime total, session count, and settings across simulated app restarts',
    () async {
      final firstRun = ProviderContainer();
      final firstNotifier = firstRun.read(salavatNotifierProvider.notifier);
      await firstNotifier.flushPersistence();

      expect(firstNotifier.setTarget(250), isTrue);
      firstNotifier.setHapticOnTarget(false);
      for (var i = 0; i < 7; i++) {
        firstNotifier.increment();
      }
      firstNotifier.resetSession();
      firstNotifier.increment();
      firstNotifier.increment();
      await firstNotifier.flushPersistence();
      firstRun.dispose();

      // Simulate full app restart with a brand new ProviderContainer.
      final secondRun = ProviderContainer();
      addTearDown(secondRun.dispose);
      final secondNotifier = secondRun.read(salavatNotifierProvider.notifier);
      await secondNotifier.flushPersistence();

      final restored = secondRun.read(salavatNotifierProvider);
      expect(restored.sessionCount, 2);
      expect(restored.lifetimeTotal, 9);
      expect(restored.target, 250);
      expect(restored.hapticOnTarget, isFalse);
      expect(restored.isLoaded, isTrue);
    },
  );

  test(
    'merges taps made before initial storage hydration without losing prior or new salavats',
    () async {
      storage.values[SecureStorageService.keySalavatCounter] =
          '{"version":1,"sessionCount":10,"lifetimeTotal":120,"target":300,"hapticOnTarget":true}';
      storage.readBlocker = Completer<void>();

      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(salavatNotifierProvider.notifier);
      // User taps 3 times immediately before storage read resolves.
      notifier.increment();
      notifier.increment();
      notifier.increment();

      storage.readBlocker!.complete();
      storage.readBlocker = null;
      await notifier.flushPersistence();

      final merged = container.read(salavatNotifierProvider);
      expect(merged.sessionCount, 13);
      expect(merged.lifetimeTotal, 123);
      expect(merged.target, 300);
    },
  );

  test(
    'validates custom targets and signals target reached without resetting either counter',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(salavatNotifierProvider.notifier);
      await notifier.flushPersistence();

      expect(notifier.setTarget(0), isFalse);
      expect(notifier.setTarget(-10), isFalse);
      expect(notifier.setTarget(kMaxSalavatTarget + 1), isFalse);
      expect(notifier.setTarget(3), isTrue);

      expect(notifier.increment(), isFalse); // 1
      expect(notifier.increment(), isFalse); // 2
      expect(notifier.increment(), isTrue); // 3 -> reached target!

      var state = container.read(salavatNotifierProvider);
      expect(state.isTargetReached, isTrue);
      expect(state.sessionCount, 3);
      expect(state.lifetimeTotal, 3);

      // Counting past target continues smoothly without resetting.
      expect(notifier.increment(), isFalse); // 4
      state = container.read(salavatNotifierProvider);
      expect(state.isTargetReached, isTrue);
      expect(state.sessionCount, 4);
      expect(state.lifetimeTotal, 4);
    },
  );

  test(
    'remains completely independent from the standard digital dhikr counter',
    () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final dhikrNotifier = container.read(tasbihNotifierProvider.notifier);
      final salavatNotifier = container.read(salavatNotifierProvider.notifier);
      await salavatNotifier.flushPersistence();

      dhikrNotifier.increment();
      dhikrNotifier.increment();
      salavatNotifier.increment();
      salavatNotifier.increment();
      salavatNotifier.increment();
      await salavatNotifier.flushPersistence();

      expect(container.read(tasbihNotifierProvider).totalCount, 2);
      expect(container.read(salavatNotifierProvider).sessionCount, 3);
      expect(container.read(salavatNotifierProvider).lifetimeTotal, 3);

      // Resetting dhikr must not alter Salavat.
      dhikrNotifier.resetCurrent();
      expect(container.read(tasbihNotifierProvider).totalCount, 0);
      expect(container.read(salavatNotifierProvider).sessionCount, 3);
      expect(container.read(salavatNotifierProvider).lifetimeTotal, 3);

      // Resetting Salavat session must not alter dhikr or Salavat lifetime.
      dhikrNotifier.increment();
      salavatNotifier.resetSession();
      expect(container.read(tasbihNotifierProvider).totalCount, 1);
      expect(container.read(salavatNotifierProvider).sessionCount, 0);
      expect(container.read(salavatNotifierProvider).lifetimeTotal, 3);
    },
  );

  test(
    'recovers cleanly when stored salavat payload is corrupted',
    () async {
      storage.values[SecureStorageService.keySalavatCounter] = '{not valid';

      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(salavatNotifierProvider.notifier);
      await notifier.flushPersistence();

      final state = container.read(salavatNotifierProvider);
      expect(state.sessionCount, 0);
      expect(state.lifetimeTotal, 0);
      expect(state.target, kDefaultSalavatTarget);
      expect(state.isLoaded, isTrue);
    },
  );
}
