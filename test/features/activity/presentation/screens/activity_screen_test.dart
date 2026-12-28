import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/features/activity/application/activity_provider.dart';
import 'package:islamfull/features/activity/domain/activity_models.dart';
import 'package:islamfull/features/activity/domain/activity_prayer_type.dart';
import 'package:islamfull/features/activity/presentation/screens/activity_screen.dart';
import 'package:islamfull/features/activity/utils/activity_date_utils.dart';
import 'package:islamfull/features/menu/application/preferences_provider.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class FakeActivityScreenRepository implements ActivityRepository {
  final Map<String, DailyActivity> records = {};
  List<CustomWorshipHabit> habits = [];

  FakeActivityScreenRepository({
    Map<String, DailyActivity>? initialRecords,
    List<CustomWorshipHabit>? initialHabits,
  }) {
    if (initialRecords != null) {
      records.addAll(initialRecords);
    } else {
      final today = ActivityDateUtils.today();
      records[today] = DailyActivity(
        date: today,
        completedPrayers: const {
          ActivityPrayerType.fajr: true,
          ActivityPrayerType.dhuhr: false,
          ActivityPrayerType.asr: false,
          ActivityPrayerType.maghrib: false,
          ActivityPrayerType.isha: false,
        },
      );
    }
    if (initialHabits != null) {
      habits = List<CustomWorshipHabit>.from(initialHabits);
    }
  }

  @override
  Future<Result<DailyActivity, ActivityFailure>> getDailyActivity(
    String date,
  ) async {
    return Success(records[date] ?? DailyActivity(date: date));
  }

  @override
  Future<Result<List<DailyActivity>, ActivityFailure>>
      getAllActivities() async {
    final list = records.values
        .where((r) => r.hasAnyRecordedActivity)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return Success(list);
  }

  @override
  Future<Result<void, ActivityFailure>> saveDailyActivity(
    DailyActivity activity,
  ) async {
    if (activity.hasAnyRecordedActivity) {
      records[activity.date] = activity;
    } else {
      records.remove(activity.date);
    }
    return const Success(null);
  }

  @override
  Future<Result<void, ActivityFailure>> deleteDailyActivity(
    String date,
  ) async {
    records.remove(date);
    return const Success(null);
  }

  @override
  Future<Result<List<CustomWorshipHabit>, ActivityFailure>>
      getCustomHabits() async {
    return Success(List.unmodifiable(habits));
  }

  @override
  Future<Result<void, ActivityFailure>> saveCustomHabits(
    List<CustomWorshipHabit> nextHabits,
  ) async {
    habits = List<CustomWorshipHabit>.from(nextHabits);
    return const Success(null);
  }
}

class _FakeConsentNotifier extends ReligiousProgressConsentNotifier {
  final bool initialGranted;

  _FakeConsentNotifier({this.initialGranted = true});

  @override
  ReligiousProgressConsentState build() {
    return ReligiousProgressConsentState(granted: initialGranted);
  }
}

void main() {
  Widget buildTestableWidget({
    double textScale = 1,
    Locale locale = const Locale('en'),
    bool consentGranted = true,
    FakeActivityScreenRepository? repository,
    String? fixedToday,
  }) {
    final repo = repository ?? FakeActivityScreenRepository();

    return ProviderScope(
      overrides: [
        hapticFeedbackProvider.overrideWithValue(false),
        religiousProgressConsentProvider.overrideWith(
          () => _FakeConsentNotifier(initialGranted: consentGranted),
        ),
        activityNotifierProvider.overrideWith(
          (ref) => ActivityNotifier(
            repo,
            todayProvider: fixedToday != null ? () => fixedToday : null,
          ),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('tr'),
          Locale('ar'),
        ],
        locale: locale,
        home: MediaQuery(
          data: MediaQueryData(
            textScaler: TextScaler.linear(textScale),
          ),
          child: const ActivityScreen(),
        ),
      ),
    );
  }

  testWidgets(
    'Activity screen exposes worship controls through semantics',
    (tester) async {
      final semanticsHandle = tester.ensureSemantics();

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Fajr'), findsOneWidget);
      expect(find.bySemanticsLabel('Dhuhr'), findsOneWidget);
      expect(find.bySemanticsLabel('Quran Reading'), findsOneWidget);
      expect(find.bySemanticsLabel('Dua & Dhikr'), findsOneWidget);
      expect(find.bySemanticsLabel('Fasting'), findsOneWidget);

      semanticsHandle.dispose();
    },
  );

  testWidgets(
    'Activity screen remains responsive with large text across all three views',
    (tester) async {
      await tester.pumpWidget(buildTestableWidget(textScale: 2));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Activity'), findsOneWidget);

      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'allows logging and undoing Quran, Dhikr, and Fasting in Daily view',
    (tester) async {
      final repo = FakeActivityScreenRepository(
        initialRecords: const {},
      );
      await tester.pumpWidget(
        buildTestableWidget(
          repository: repo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Fasting'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Quran Reading'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quran Reading'));
      await tester.pumpAndSettle();
      expect(repo.records['2026-08-30']?.quranReadingOccurred, isTrue);

      // Tapping again cleanly undoes Quran reading
      await tester.tap(find.text('Quran Reading'));
      await tester.pumpAndSettle();
      expect(repo.records['2026-08-30'], isNull);

      await tester.ensureVisible(find.text('Dua & Dhikr'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dua & Dhikr'));
      await tester.pumpAndSettle();
      expect(repo.records['2026-08-30']?.dhikrOccurred, isTrue);

      await tester.ensureVisible(find.text('Fasting'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fasting'));
      await tester.pumpAndSettle();
      expect(repo.records['2026-08-30']?.fastingOccurred, isTrue);
    },
  );

  testWidgets(
    'supports adding a personal worship goal and viewing Insights',
    (tester) async {
      final repo = FakeActivityScreenRepository(
        initialRecords: const {
          '2026-08-30': DailyActivity(
            date: '2026-08-30',
            completedPrayers: {
              ActivityPrayerType.fajr: true,
              ActivityPrayerType.dhuhr: true,
              ActivityPrayerType.asr: true,
            },
            quranReadingOccurred: true,
          ),
        },
      );

      await tester.pumpWidget(
        buildTestableWidget(
          repository: repo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Add personal goal'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add personal goal'));
      await tester.pumpAndSettle();

      // Select preset chip 'Duha Prayer' and save
      await tester.ensureVisible(find.text('Duha Prayer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Duha Prayer'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(repo.habits, hasLength(1));
      expect(repo.habits.first.title, 'Duha Prayer');
      expect(find.text('Duha Prayer'), findsOneWidget);

      // Scroll back to the top switcher and open Insights
      await tester.scrollUntilVisible(
        find.text('Insights'),
        -300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();

      expect(find.text('Recorded on 1 of 7 days'), findsOneWidget);
      expect(find.text('30 Days'), findsOneWidget);

      await tester.tap(find.text('30 Days'));
      await tester.pumpAndSettle();
      expect(find.text('Recorded on 1 of 30 days'), findsOneWidget);
    },
  );

  testWidgets(
    'renders empty insights cleanly when no days are recorded',
    (tester) async {
      final emptyRepo = FakeActivityScreenRepository(initialRecords: const {});

      await tester.pumpWidget(
        buildTestableWidget(
          repository: emptyRepo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();
      expect(find.text('No recorded days in this period'), findsOneWidget);
    },
  );

  testWidgets(
    'renders consent gate when optional local progress saving is not granted',
    (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          consentGranted: false,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Allow Local Progress Saving'), findsOneWidget);
    },
  );

  testWidgets(
    'allows navigating Calendar and opening a past date to edit',
    (tester) async {
      final repo = FakeActivityScreenRepository(
        initialRecords: const {
          '2026-08-28': DailyActivity(
            date: '2026-08-28',
            completedPrayers: {ActivityPrayerType.fajr: true},
            note: 'Quiet morning',
          ),
        },
      );

      await tester.pumpWidget(
        buildTestableWidget(
          repository: repo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();

      // Tap day 28 in the monthly calendar grid
      await tester.tap(find.text('28').first);
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Edit this day'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Quiet morning'), findsOneWidget);

      await tester.tap(find.text('Edit this day'));
      await tester.pumpAndSettle();

      // Back in Daily view showing Jump to Today button for the past date
      expect(find.text('Jump to Today'), findsOneWidget);
    },
  );

  testWidgets(
    'renders correctly in Turkish and Arabic RTL without overflow',
    (tester) async {
      final repo = FakeActivityScreenRepository(
        initialRecords: const {
          '2026-08-30': DailyActivity(
            date: '2026-08-30',
            completedPrayers: {ActivityPrayerType.fajr: true},
            dhikrOccurred: true,
          ),
        },
      );

      // Turkish locale
      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('tr'),
          repository: repo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('İbadetlerim'), findsOneWidget);
      expect(find.text('Günlük'), findsOneWidget);
      expect(find.text('Takvim'), findsOneWidget);
      expect(find.text('Değerlendirme'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Arabic RTL locale
      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('ar'),
          repository: repo,
          fixedToday: '2026-08-30',
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('عباداتي'), findsOneWidget);
      expect(find.text('اليومي'), findsOneWidget);
      expect(find.text('التقويم'), findsOneWidget);
      expect(find.text('التقييم'), findsOneWidget);

      final directionality = Directionality.of(
        tester.element(find.text('عباداتي')),
      );
      expect(directionality, TextDirection.rtl);
      expect(tester.takeException(), isNull);

      // Verify Calendar and Insights in Arabic RTL also render without error
      await tester.tap(find.text('التقويم'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('التقييم'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
