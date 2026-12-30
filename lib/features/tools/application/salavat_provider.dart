import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/storage/secure_storage_service.dart';

const List<int> kSalavatPresetTargets = <int>[33, 100, 300, 500, 1000];
const int kDefaultSalavatTarget = 100;
const int kMaxSalavatTarget = 1000000;

@immutable
class SalavatState {
  final int sessionCount;
  final int lifetimeTotal;
  final int target;
  final bool hapticOnTarget;
  final bool isLoaded;

  const SalavatState({
    this.sessionCount = 0,
    this.lifetimeTotal = 0,
    this.target = kDefaultSalavatTarget,
    this.hapticOnTarget = true,
    this.isLoaded = false,
  });

  bool get isTargetReached => target > 0 && sessionCount >= target;

  double get sessionProgress {
    if (target <= 0) {
      return 0;
    }
    return (sessionCount / target).clamp(0.0, 1.0);
  }

  int get remainingToTarget =>
      target > sessionCount ? target - sessionCount : 0;

  bool get hasNonDefaultData =>
      lifetimeTotal > 0 ||
      sessionCount > 0 ||
      target != kDefaultSalavatTarget ||
      !hapticOnTarget;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'version': 1,
      'sessionCount': sessionCount,
      'lifetimeTotal': lifetimeTotal,
      'target': target,
      'hapticOnTarget': hapticOnTarget,
    };
  }

  static SalavatState? tryParseMap(Map<String, dynamic> map) {
    final rawSession = map['sessionCount'];
    final rawLifetime = map['lifetimeTotal'];
    if (rawSession is! int || rawSession < 0) {
      return null;
    }
    if (rawLifetime is! int || rawLifetime < 0) {
      return null;
    }

    var target = kDefaultSalavatTarget;
    if (map.containsKey('target')) {
      final rawTarget = map['target'];
      if (rawTarget is! int || rawTarget < 1 || rawTarget > kMaxSalavatTarget) {
        return null;
      }
      target = rawTarget;
    }

    var hapticOnTarget = true;
    if (map.containsKey('hapticOnTarget')) {
      final rawHaptic = map['hapticOnTarget'];
      if (rawHaptic is! bool) {
        return null;
      }
      hapticOnTarget = rawHaptic;
    }

    // Defensive invariant: permanent lifetime total is never less than session.
    final safeLifetime = math.max(rawLifetime, rawSession);

    return SalavatState(
      sessionCount: rawSession,
      lifetimeTotal: safeLifetime,
      target: target,
      hapticOnTarget: hapticOnTarget,
      isLoaded: true,
    );
  }

  static SalavatState? tryParseJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }
      return tryParseMap(decoded);
    } catch (_) {
      return null;
    }
  }

  SalavatState copyWith({
    int? sessionCount,
    int? lifetimeTotal,
    int? target,
    bool? hapticOnTarget,
    bool? isLoaded,
  }) {
    return SalavatState(
      sessionCount: sessionCount ?? this.sessionCount,
      lifetimeTotal: lifetimeTotal ?? this.lifetimeTotal,
      target: target ?? this.target,
      hapticOnTarget: hapticOnTarget ?? this.hapticOnTarget,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }
}

final salavatNotifierProvider = NotifierProvider<SalavatNotifier, SalavatState>(
  SalavatNotifier.new,
);

/// Manages the independent Digital Salavat Counter.
///
/// Maintains two strictly separated counts:
/// - [SalavatState.sessionCount]: resettable by the user for a new session.
/// - [SalavatState.lifetimeTotal]: permanent, monotonically increasing total
///   persisted locally that is NEVER reset or deleted by session reset actions.
class SalavatNotifier extends Notifier<SalavatState> {
  SecureStorageService? get _storage =>
      getIt.isRegistered<SecureStorageService>()
          ? getIt<SecureStorageService>()
          : null;

  bool _disposed = false;
  bool _loadedFromStorage = false;
  int _pendingSessionDelta = 0;
  int _pendingLifetimeDelta = 0;
  bool _sessionResetBeforeLoad = false;
  bool _targetChangedBeforeLoad = false;
  bool _hapticChangedBeforeLoad = false;
  Future<void> _writeQueue = Future<void>.value();
  Future<void> _loadFuture = Future<void>.value();

  @override
  SalavatState build() {
    _disposed = false;
    _loadedFromStorage = false;
    _pendingSessionDelta = 0;
    _pendingLifetimeDelta = 0;
    _sessionResetBeforeLoad = false;
    _targetChangedBeforeLoad = false;
    _hapticChangedBeforeLoad = false;
    _writeQueue = Future<void>.value();

    ref.onDispose(() {
      _disposed = true;
    });

    _loadFuture = Future.microtask(_loadFromStorage);
    return const SalavatState();
  }

  /// Increments both session count and permanent lifetime total by 1.
  ///
  /// Returns `true` when this tap reaches the configured [SalavatState.target].
  /// Reaching the target NEVER resets either counter.
  bool increment() {
    final nextSession = state.sessionCount + 1;
    final nextLifetime = state.lifetimeTotal + 1;

    if (!_loadedFromStorage) {
      _pendingSessionDelta += 1;
      _pendingLifetimeDelta += 1;
    }

    state = state.copyWith(
      sessionCount: nextSession,
      lifetimeTotal: nextLifetime,
    );

    if (_loadedFromStorage) {
      _enqueuePersist(state);
    }

    return state.target > 0 && nextSession == state.target;
  }

  /// Resets ONLY the current session count to 0.
  ///
  /// Permanent [SalavatState.lifetimeTotal] is strictly preserved.
  void resetSession() {
    if (!_loadedFromStorage) {
      _sessionResetBeforeLoad = true;
      _pendingSessionDelta = 0;
    }

    if (state.sessionCount == 0) {
      return;
    }

    state = state.copyWith(
      sessionCount: 0,
    );

    if (_loadedFromStorage) {
      _enqueuePersist(state);
    }
  }

  /// Updates the Salavat session target without changing either counter.
  bool setTarget(int newTarget) {
    if (newTarget < 1 || newTarget > kMaxSalavatTarget) {
      return false;
    }

    if (!_loadedFromStorage) {
      _targetChangedBeforeLoad = true;
    }

    if (state.target == newTarget) {
      return true;
    }

    state = state.copyWith(
      target: newTarget,
    );

    if (_loadedFromStorage) {
      _enqueuePersist(state);
    }

    return true;
  }

  /// Toggles target-reached haptic notification preference for Salavat mode.
  void setHapticOnTarget(bool enabled) {
    if (!_loadedFromStorage) {
      _hapticChangedBeforeLoad = true;
    }

    if (state.hapticOnTarget == enabled) {
      return;
    }

    state = state.copyWith(
      hapticOnTarget: enabled,
    );

    if (_loadedFromStorage) {
      _enqueuePersist(state);
    }
  }

  /// Waits for initial storage hydration and any queued persistence writes.
  @visibleForTesting
  Future<void> flushPersistence() async {
    await _loadFuture;
    await _writeQueue;
  }

  Future<void> _loadFromStorage() async {
    final storage = _storage;
    if (storage == null) {
      _loadedFromStorage = true;
      if (!_disposed) {
        state = state.copyWith(isLoaded: true);
      }
      return;
    }

    SalavatState? persisted;
    try {
      final raw = await storage.getSalavatCounterData();
      persisted = SalavatState.tryParseJsonString(raw);
    } catch (_) {
      persisted = null;
    }

    if (_disposed) {
      return;
    }

    final baseSession = persisted?.sessionCount ?? 0;
    final baseLifetime = persisted?.lifetimeTotal ?? 0;
    final baseTarget = persisted?.target ?? kDefaultSalavatTarget;
    final baseHaptic = persisted?.hapticOnTarget ?? true;

    final mergedSession = _sessionResetBeforeLoad
        ? _pendingSessionDelta
        : baseSession + _pendingSessionDelta;
    final mergedLifetime = math.max(
      baseLifetime + _pendingLifetimeDelta,
      mergedSession,
    );
    final mergedTarget = _targetChangedBeforeLoad ? state.target : baseTarget;
    final mergedHaptic =
        _hapticChangedBeforeLoad ? state.hapticOnTarget : baseHaptic;

    final hadPreLoadChanges = _pendingSessionDelta > 0 ||
        _pendingLifetimeDelta > 0 ||
        _sessionResetBeforeLoad ||
        _targetChangedBeforeLoad ||
        _hapticChangedBeforeLoad;

    _loadedFromStorage = true;
    _pendingSessionDelta = 0;
    _pendingLifetimeDelta = 0;
    _sessionResetBeforeLoad = false;
    _targetChangedBeforeLoad = false;
    _hapticChangedBeforeLoad = false;

    final mergedState = SalavatState(
      sessionCount: mergedSession,
      lifetimeTotal: mergedLifetime,
      target: mergedTarget,
      hapticOnTarget: mergedHaptic,
      isLoaded: true,
    );
    state = mergedState;

    if (hadPreLoadChanges) {
      _enqueuePersist(mergedState);
    }
  }

  void _enqueuePersist(SalavatState snapshot) {
    final storage = _storage;
    if (storage == null) {
      return;
    }

    final encoded = jsonEncode(snapshot.toJson());
    _writeQueue = _writeQueue.then<void>(
      (_) async {
        try {
          await storage.setSalavatCounterData(encoded);
        } catch (_) {
          // Keep in-memory counts usable even if a platform storage write fails.
        }
      },
    );
  }
}
