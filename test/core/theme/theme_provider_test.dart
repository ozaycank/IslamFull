import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/core/theme/theme_provider.dart';

class _InMemoryThemeStorage extends SecureStorageService {
  String? savedTheme;
  bool failReads = false;
  bool failWrites = false;

  _InMemoryThemeStorage({this.savedTheme});

  @override
  Future<String?> getThemeModePreference() async {
    if (failReads) {
      throw Exception('storage read failed');
    }
    return savedTheme;
  }

  @override
  Future<void> setThemeModePreference(String value) async {
    if (failWrites) {
      throw Exception('storage write failed');
    }
    if (value != 'system' && value != 'light' && value != 'dark') {
      throw ArgumentError.value(value, 'value');
    }
    savedTheme = value;
  }
}

void main() {
  final getIt = GetIt.instance;

  setUp(() async {
    await getIt.reset();
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('ThemeModeNotifier', () {
    test('defaults to ThemeMode.light on first launch when no preference exists',
        () async {
      final storage = _InMemoryThemeStorage();
      getIt.registerSingleton<SecureStorageService>(storage);

      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), ThemeMode.light);

      // Allow the async _loadThemeMode microtask to complete.
      await Future<void>.delayed(Duration.zero);
      expect(container.read(themeModeProvider), ThemeMode.light);
    });

    test('persists and reloads explicit system and dark selections', () async {
      final storage = _InMemoryThemeStorage();
      getIt.registerSingleton<SecureStorageService>(storage);

      final firstContainer = ProviderContainer();
      addTearDown(firstContainer.dispose);

      expect(firstContainer.read(themeModeProvider), ThemeMode.light);
      await Future<void>.delayed(Duration.zero);

      await firstContainer
          .read(themeModeProvider.notifier)
          .setThemeMode(ThemeMode.system);
      expect(firstContainer.read(themeModeProvider), ThemeMode.system);
      expect(storage.savedTheme, 'system');

      // Simulate restart with persisted 'system' preference.
      final systemContainer = ProviderContainer();
      addTearDown(systemContainer.dispose);
      systemContainer.read(themeModeProvider);
      await Future<void>.delayed(Duration.zero);
      expect(systemContainer.read(themeModeProvider), ThemeMode.system);

      // Switch to dark and simulate restart.
      await systemContainer
          .read(themeModeProvider.notifier)
          .setThemeMode(ThemeMode.dark);
      expect(storage.savedTheme, 'dark');

      final darkContainer = ProviderContainer();
      addTearDown(darkContainer.dispose);
      darkContainer.read(themeModeProvider);
      await Future<void>.delayed(Duration.zero);
      expect(darkContainer.read(themeModeProvider), ThemeMode.dark);
    });

    test('falls back to ThemeMode.light on storage read error', () async {
      final storage = _InMemoryThemeStorage()..failReads = true;
      getIt.registerSingleton<SecureStorageService>(storage);

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(themeModeProvider);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(themeModeProvider), ThemeMode.light);
    });

    test('restores previous ThemeMode when persistence write fails', () async {
      final storage = _InMemoryThemeStorage(savedTheme: 'light')
        ..failWrites = true;
      getIt.registerSingleton<SecureStorageService>(storage);

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(themeModeProvider);
      await Future<void>.delayed(Duration.zero);

      await expectLater(
        () => container
            .read(themeModeProvider.notifier)
            .setThemeMode(ThemeMode.dark),
        throwsException,
      );
      expect(container.read(themeModeProvider), ThemeMode.light);
    });
  });
}
