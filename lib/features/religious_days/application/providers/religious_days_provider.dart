import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import '../../domain/entities/religious_day_event.dart';
import '../../domain/repositories/religious_days_repository.dart';
import '../../domain/services/upcoming_religious_days_resolver.dart';
import '../../infrastructure/datasources/religious_days_local_data_source.dart';
import '../../infrastructure/repositories/religious_days_repository_impl.dart';

final religiousDaysLocalDataSourceProvider =
    Provider<ReligiousDaysLocalDataSource>((ref) {
      return ReligiousDaysLocalDataSourceImpl();
    });

final religiousDaysRepositoryProvider = Provider<ReligiousDaysRepository>((
  ref,
) {
  return ReligiousDaysRepositoryImpl(
    ref.watch(religiousDaysLocalDataSourceProvider),
  );
});

/// Loads and retains the bundled religious days calendar once per container.
final religiousDaysCalendarProvider = FutureProvider<ReligiousDaysCalendar>((
  ref,
) {
  return ref.watch(religiousDaysRepositoryProvider).getCalendar();
});

/// Tracks only the civil calendar date from [prayerTargetTimeProvider] so the
/// upcoming religious days UI stays aligned with the selected prayer location's
/// timezone without rebuilding every second.
final religiousDaysReferenceDateProvider = Provider<DateTime>((ref) {
  final (year, month, day) = ref.watch(
    prayerTargetTimeProvider.select(
      (dateTime) => (dateTime.year, dateTime.month, dateTime.day),
    ),
  );
  return DateTime(year, month, day);
});

/// Resolves the next upcoming or ongoing Kandil, Bayram, and Religious Day.
final upcomingReligiousDaysProvider =
    Provider<AsyncValue<UpcomingReligiousDaysSummary>>((ref) {
      final calendarAsync = ref.watch(religiousDaysCalendarProvider);
      final referenceDate = ref.watch(religiousDaysReferenceDateProvider);

      return calendarAsync.whenData(
        (calendar) => resolveUpcomingReligiousDays(
          calendar: calendar,
          referenceDate: referenceDate,
        ),
      );
    });
