import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/prayer/prayer_times/presentation/providers/prayer_live_state_provider.dart';
import 'package:islamfull/features/religious_days/presentation/widgets/upcoming_religious_days_section.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildTestable({
    required DateTime referenceTime,
    Locale locale = const Locale('tr'),
    double? width,
    double textScale = 1.0,
  }) {
    Widget child = const Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: UpcomingReligiousDaysSection(),
      ),
    );

    if (width != null || textScale != 1.0) {
      child = MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: SizedBox(width: width, child: child),
      );
    }

    return ProviderScope(
      overrides: [prayerTargetTimeProvider.overrideWithValue(referenceTime)],
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: child,
      ),
    );
  }

  testWidgets(
    'displays 2028 dual-date Kandil notation with evening start and Türkiye calendar note in TR',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestable(
            referenceTime: DateTime(2028, 1, 11, 14, 0),
            locale: const Locale('tr'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Yaklaşan Özel Günler'), findsOneWidget);
        expect(
          find.text('Türkiye Diyanet takvimi (2027–2028)'),
          findsOneWidget,
        );

        // Kandil: 11/12 Ocak 2028 Berat Kandili (Salı akşamı) -> Bu akşam
        expect(find.text('Yaklaşan Kandil / Mübarek Gece'), findsOneWidget);
        expect(find.text('Berat Kandili'), findsOneWidget);
        expect(find.text('11/12 Ocak 2028 · Salı akşamı'), findsOneWidget);
        expect(find.text('14/15 Şaban 1449'), findsOneWidget);
        expect(find.text('Bu akşam'), findsOneWidget);

        // Bayram: 26–28 Şubat 2028 Ramazan Bayramı
        expect(find.text('Yaklaşan Bayram'), findsOneWidget);
        expect(find.text('Ramazan Bayramı'), findsOneWidget);
        expect(find.text('26–28 Şubat 2028'), findsOneWidget);

        // Dinî Gün: 28 Ocak 2028 Ramazan Başlangıcı
        expect(find.text('Yaklaşan Dinî Gün'), findsOneWidget);
        expect(find.text('Ramazan Başlangıcı'), findsOneWidget);
        expect(find.text('17 gün kaldı'), findsOneWidget);
      });
    },
  );

  testWidgets(
    'displays ongoing Eid day status instead of hiding the holiday during Bayram',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestable(
            referenceTime: DateTime(2027, 3, 10, 10, 0),
            locale: const Locale('tr'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Ramazan Bayramı'), findsOneWidget);
        expect(
          find.text('Bayram devam ediyor · Bayramın 2. günü'),
          findsOneWidget,
        );
      });
    },
  );

  testWidgets(
    'handles post-2028 out-of-coverage dates gracefully without fabricating events',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestable(
            referenceTime: DateTime(2029, 2, 1, 9, 0),
            locale: const Locale('tr'),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text(
            '2028 sonrası için güncel Türkiye Diyanet dinî günler takvimi henüz eklenmedi.',
          ),
          findsOneWidget,
        );
        expect(find.text('Miraç Kandili'), findsNothing);
        expect(find.text('Ramazan Bayramı'), findsNothing);
      });
    },
  );

  testWidgets(
    'renders localized English and Arabic labels without overflow on narrow large-text layouts',
    (tester) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          buildTestable(
            referenceTime: DateTime(2028, 1, 11, 14, 0),
            locale: const Locale('en'),
            width: 320,
            textScale: 2.0,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Upcoming Special Days'), findsOneWidget);
        expect(find.text('Tonight'), findsOneWidget);

        await tester.pumpWidget(
          buildTestable(
            referenceTime: DateTime(2028, 1, 11, 14, 0),
            locale: const Locale('ar'),
            width: 320,
            textScale: 2.0,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('الأيام الدينية القادمة'), findsOneWidget);
        expect(find.text('هذا المساء'), findsOneWidget);
      });
    },
  );
}
