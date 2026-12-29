import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/base/result.dart';
import '../../../../core/di/injection_container.dart';
import '../../../prayer/calculation_methods/domain/entities/asr_convention.dart';
import '../../../prayer/calculation_methods/domain/repositories/calculation_method_repository.dart';
import '../../../prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import '../../../prayer/shared/domain/errors/prayer_failure.dart';
import '../../../prayer/shared/infrastructure/datasources/prayer_local_data_source.dart';
import '../states/prayer_settings_state.dart';

final prayerSettingsNotifierProvider =
    NotifierProvider<PrayerSettingsNotifier, PrayerSettingsState>(
  PrayerSettingsNotifier.new,
);

class PrayerSettingsNotifier extends Notifier<PrayerSettingsState> {
  CalculationMethodRepository get _repository =>
      getIt<CalculationMethodRepository>();
  PrayerLocalDataSource get _localDataSource => getIt<PrayerLocalDataSource>();
  bool _disposed = false;

  @override
  PrayerSettingsState build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
    });

    Future.microtask(
      () => loadSettings(),
    );

    return const PrayerSettingsState();
  }

  Future<void> loadSettings() async {
    if (_disposed) {
      return;
    }

    state = state.copyWith(
      isLoading: true,
      failure: () => null,
    );

    try {
      final methodsResult = await _repository.getCalculationMethods();
      final asrConventionsResult = await _repository.getAsrConventions();

      final selectedMethodId =
          await _localDataSource.getSelectedCalculationMethodId() ??
              'diyar_turk';

      final selectedAsrConventionId =
          await _localDataSource.getSelectedAsrConventionId() ??
              AsrConvention.singleShadowId;

      final selectedHighLat =
          await _localDataSource.getSelectedHighLatitudeStrategy();

      if (_disposed) {
        return;
      }

      if (methodsResult case Success(value: final methods)) {
        if (asrConventionsResult case Success(value: final asrConventions)) {
          state = state.copyWith(
            isLoading: false,
            availableMethods: methods,
            availableAsrConventions: asrConventions,
            selectedMethodId: selectedMethodId,
            selectedAsrConventionId: selectedAsrConventionId,
            selectedHighLatStrategy: selectedHighLat,
          );

          return;
        }
      }

      state = state.copyWith(
        isLoading: false,
        failure: () => const PrayerCalculationFailure(
          'Failed to load settings',
        ),
      );
    } catch (_) {
      if (_disposed) {
        return;
      }

      state = state.copyWith(
        isLoading: false,
        failure: () => const PrayerCalculationFailure(
          'Failed to load settings',
        ),
      );
    }
  }

  Future<bool> updateMethod(
    String id,
  ) async {
    state = state.copyWith(
      isSaving: true,
      failure: () => null,
    );

    try {
      final result = await _repository.updateCalculationMethod(
        id,
      );

      if (_disposed) {
        return false;
      }

      switch (result) {
        case Success():
          state = state.copyWith(
            isSaving: false,
            selectedMethodId: id,
          );
          return true;
        case ResultFailure(failure: final failure):
          state = state.copyWith(
            isSaving: false,
            failure: () => failure,
          );
          return false;
      }
    } catch (_) {
      if (!_disposed) {
        state = state.copyWith(
          isSaving: false,
          failure: () => const PrayerCalculationFailure(
            'Failed to save calculation method',
          ),
        );
      }
      return false;
    }
  }

  Future<bool> updateAsrConvention(
    String id,
  ) async {
    state = state.copyWith(
      isSaving: true,
      failure: () => null,
    );

    try {
      final result = await _repository.updateAsrConvention(
        id,
      );

      if (_disposed) {
        return false;
      }

      switch (result) {
        case Success():
          state = state.copyWith(
            isSaving: false,
            selectedAsrConventionId: id,
          );
          return true;
        case ResultFailure(failure: final failure):
          state = state.copyWith(
            isSaving: false,
            failure: () => failure,
          );
          return false;
      }
    } catch (_) {
      if (!_disposed) {
        state = state.copyWith(
          isSaving: false,
          failure: () => const PrayerCalculationFailure(
            'Failed to save Asr convention',
          ),
        );
      }
      return false;
    }
  }

  Future<bool> updateHighLatitudeStrategy(
    HighLatitudeStrategy strategy,
  ) async {
    state = state.copyWith(
      isSaving: true,
      failure: () => null,
    );

    try {
      await _localDataSource.saveSelectedHighLatitudeStrategy(
        strategy,
      );

      if (_disposed) {
        return false;
      }

      state = state.copyWith(
        isSaving: false,
        selectedHighLatStrategy: strategy,
      );

      return true;
    } catch (_) {
      if (!_disposed) {
        state = state.copyWith(
          isSaving: false,
          failure: () => const PrayerCalculationFailure(
            'Failed to save strategy',
          ),
        );
      }

      return false;
    }
  }
}
