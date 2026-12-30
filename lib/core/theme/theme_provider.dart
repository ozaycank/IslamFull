import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../di/injection_container.dart';
import '../storage/secure_storage_service.dart';

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  SecureStorageService get _storage => getIt<SecureStorageService>();
  bool _disposed = false;

  @override
  ThemeMode build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
    });

    Future.microtask(_loadThemeMode);

    return ThemeMode.light;
  }

  Future<void> setThemeMode(
    ThemeMode mode,
  ) async {
    if (state == mode) {
      return;
    }

    final previousMode = state;

    state = mode;

    try {
      await _storage.setThemeModePreference(
        mode.name,
      );
    } catch (_) {
      // Restore the previous value if persistence fails.
      if (!_disposed) {
        state = previousMode;
      }
      rethrow;
    }
  }

  Future<void> _loadThemeMode() async {
    try {
      final savedValue = await _storage.getThemeModePreference();
      if (_disposed) {
        return;
      }

      state = _parseThemeMode(
        savedValue,
      );
    } catch (_) {
      if (!_disposed) {
        state = ThemeMode.light;
      }
    }
  }

  ThemeMode _parseThemeMode(
    String? value,
  ) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
  }
}
