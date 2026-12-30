import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TasbihPreset {
  free,
  subhanallah,
  alhamdulillah,
  allahuAkbar,
  tahlil,
  istighfar,
}

const List<int> kTasbihTargets = <int>[33, 99, 100];

class TasbihState {
  final TasbihPreset preset;
  final int target;
  final Map<TasbihPreset, int> countsByPreset;

  const TasbihState({
    this.preset = TasbihPreset.free,
    this.target = 33,
    this.countsByPreset = const <TasbihPreset, int>{},
  });

  int get totalCount => countsByPreset[preset] ?? 0;

  int get completedRounds => target > 0 ? totalCount ~/ target : 0;

  int get currentRoundCount {
    if (target <= 0 || totalCount == 0) {
      return 0;
    }
    final remainder = totalCount % target;
    return remainder == 0 ? target : remainder;
  }

  double get roundProgress {
    if (target <= 0) {
      return 0;
    }
    return (currentRoundCount / target).clamp(0.0, 1.0);
  }

  TasbihState copyWith({
    TasbihPreset? preset,
    int? target,
    Map<TasbihPreset, int>? countsByPreset,
  }) {
    return TasbihState(
      preset: preset ?? this.preset,
      target: target ?? this.target,
      countsByPreset: countsByPreset ?? this.countsByPreset,
    );
  }
}

final tasbihNotifierProvider = NotifierProvider<TasbihNotifier, TasbihState>(
  TasbihNotifier.new,
);

class TasbihNotifier extends Notifier<TasbihState> {
  @override
  TasbihState build() => const TasbihState();

  /// Increments the active preset count and returns `true` when this tap
  /// completes a full target round.
  bool increment() {
    final nextCount = state.totalCount + 1;
    final updated = Map<TasbihPreset, int>.from(state.countsByPreset)
      ..[state.preset] = nextCount;
    state = state.copyWith(
      countsByPreset: Map<TasbihPreset, int>.unmodifiable(updated),
    );
    return state.target > 0 && nextCount % state.target == 0;
  }

  void decrement() {
    if (state.totalCount <= 0) {
      return;
    }
    final nextCount = state.totalCount - 1;
    final updated = Map<TasbihPreset, int>.from(state.countsByPreset)
      ..[state.preset] = nextCount;
    state = state.copyWith(
      countsByPreset: Map<TasbihPreset, int>.unmodifiable(updated),
    );
  }

  void setTarget(int newTarget) {
    if (newTarget <= 0 || newTarget == state.target) {
      return;
    }
    state = state.copyWith(target: newTarget);
  }

  void selectPreset(TasbihPreset preset) {
    if (preset == state.preset) {
      return;
    }
    state = state.copyWith(preset: preset);
  }

  void resetCurrent() {
    final updated = Map<TasbihPreset, int>.from(state.countsByPreset)
      ..[state.preset] = 0;
    state = state.copyWith(
      countsByPreset: Map<TasbihPreset, int>.unmodifiable(updated),
    );
  }
}
