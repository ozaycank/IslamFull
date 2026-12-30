import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/religious_days/presentation/screens/religious_days_calendar_screen.dart';
import 'package:islamfull/features/religious_days/presentation/widgets/upcoming_religious_days_section.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildCalendarApp({
    required DateTime referenceTime,
    Locale locale = const Locale('tr'),
    double textScale = 1.0,
    Size surfaceSize = const Size(390, 844),
  }) {
    return ProviderScope(
      overrides: [prayerTargetTimeProvider.overrideWithValue(referenceTime)],
      child: MaterialApp(
        key: ValueKey(locale.languageCode),
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: MediaQuery(
          data: MediaQueryData(
            size: surfaceSize,
            textScaler: TextScaler.linear(textScale),
          ),
          child: const ReligiousDaysCalendarScreen(),
        ),
      ),
    );
  }

  testWidgets(
    'renders full 2027-2028 calendar, filters by year and category, and marks passed vs upcoming events',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildCalendarApp(
            referenceTime: DateTime(2028, 1, 11, 12, 0),
            locale: const Locale('tr'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Dinî Günler Takvimi'), findsWidgets);
        expect(
          find.text('Türkiye Diyanet takvimi (2027–2028)'),
          findsOneWidget,
        );

        // Year 2027 events exist initially and are marked Passed on 2028-01-11
        expect(find.text('Geçti'), findsWidgets);

        // Filter to 2028 + Kandil category
        await tester.tap(find.byKey(const ValueKey('religiousDaysYear_2028')));
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('religiousDaysType_kandil')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Berat Kandili'), findsWidgets);
        expect(find.text('Bu akşam'), findsOneWidget);
        expect(find.text('Ramazan Bayramı'), findsNothing);
      });
    },
  );

  testWidgets(
    'renders overflow-free in Arabic RTL at 2.0x text scale on 320px compact screen',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildCalendarApp(
            referenceTime: DateTime(2027, 2, 1, 10, 0),
            locale: const Locale('ar'),
            textScale: 2.0,
            surfaceSize: const Size(320, 568),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          Directionality.of(
            tester.element(find.byType(ReligiousDaysCalendarScreen)),
          ),
          TextDirection.rtl,
        );
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets(
    'navigates from UpcomingReligiousDaysSection Full calendar button to ReligiousDaysCalendarScreen',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/home-preview',
        routes: [
          GoRoute(
            path: '/home-preview',
            builder: (_, __) => const Scaffold(
              body: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: UpcomingReligiousDaysSection(),
              ),
            ),
          ),
          GoRoute(
            path: AppRoutes.religiousDays,
            builder: (_, __) => const ReligiousDaysCalendarScreen(),
          ),
        ],
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              prayerTargetTimeProvider.overrideWithValue(
                DateTime(2027, 1, 1, 9, 0),
              ),
            ],
            child: MaterialApp.router(
              locale: const Locale('en'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              routerConfig: router,
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('homeViewFullReligiousCalendarButton')),
        );
        await tester.pumpAndSettle();

        expect(find.byType(ReligiousDaysCalendarScreen), findsOneWidget);
      });
    },
  );
}
