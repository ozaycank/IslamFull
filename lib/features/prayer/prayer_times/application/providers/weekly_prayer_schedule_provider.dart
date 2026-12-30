import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/base/result.dart';
import '../../../../../core/di/injection_container.dart';
import '../../domain/entities/prayer_day.dart';
import '../../domain/repositories/prayer_times_repository.dart';
import 'prayer_times_notifier.dart';

/// Computes a 7-day offline prayer schedule starting from the currently active
/// civil day in [prayerTimesNotifierProvider].
///
/// Recomputes automatically whenever location, calculation method, Asr
/// convention, high-latitude strategy, or civil date changes because
/// [prayerTimesNotifierProvider] refreshes `schedule.today` on each change.
final weeklyPrayerScheduleProvider = FutureProvider<List<PrayerDay>>((ref) async {
  final snapshot = ref.watch(
    prayerTimesNotifierProvider.select(
      (state) => (
        location: state.location,
        today: state.schedule?.today,
      ),
    ),
  );

  final location = snapshot.location;
  final today = snapshot.today;
  if (location == null || today == null) {
    return const <PrayerDay>[];
  }

  if (!getIt.isRegistered<PrayerTimesRepository>()) {
    return List<PrayerDay>.unmodifiable(<PrayerDay>[today]);
  }

  final repository = getIt<PrayerTimesRepository>();
  final days = <PrayerDay>[today];
  final baseUtc = DateTime.utc(
    today.targetDate.year,
    today.targetDate.month,
    today.targetDate.day,
  );

  for (var offset = 1; offset < 7; offset++) {
    final targetDate = baseUtc.add(Duration(days: offset));
    final result = await repository.getPrayerTimes(location, targetDate);
    if (result case Success(value: final day)) {
      days.add(day);
    }
  }

  return List<PrayerDay>.unmodifiable(days);
});
