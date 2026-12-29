import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/dua/presentation/screens/duas_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildApp(Locale locale) {
    return MaterialApp(
      key: ValueKey(locale.languageCode),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const DuasScreen(),
    );
  }

  testWidgets(
      'renders Duas sections in TR, EN, AR and expands a dua entry with RTL Arabic text',
      (tester) async {
    for (final locale in const [Locale('tr'), Locale('en'), Locale('ar')]) {
      await tester.pumpWidget(buildApp(locale));
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(DuasScreen)),
      )!;

      expect(find.text(l10n.duasTitle), findsWidgets);
      expect(find.text(l10n.duasEverydaySection), findsWidgets);
      expect(find.text(l10n.duasQuranicSection), findsWidgets);

      await tester.scrollUntilVisible(
        find.text(l10n.duaWakeTitle),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(l10n.duaWakeTitle));
      await tester.pumpAndSettle();

      expect(find.text(l10n.duaWakeArabic), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text(l10n.duaWakeArabic))),
        TextDirection.rtl,
      );
      expect(find.text(l10n.duaWakeMeaning), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets(
    'filters by Quranic Rabbana category, searches, shows empty state, and copies dua to clipboard',
    (tester) async {
      String? copiedText;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedText =
              (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
        }
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      await tester.pumpWidget(buildApp(const Locale('tr')));
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(DuasScreen)),
      )!;

      // Filter to Quranic Duas category
      await tester.tap(find.byKey(const ValueKey('duasCategory_quranic')));
      await tester.pumpAndSettle();

      expect(find.text(l10n.duaWakeTitle), findsNothing);
      await tester.scrollUntilVisible(
        find.text(l10n.duaRabbanaGoodnessTitle),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(l10n.duaRabbanaGoodnessTitle), findsOneWidget);

      // Expand Rabbana Goodness dua and copy it
      await tester.tap(find.text(l10n.duaRabbanaGoodnessTitle));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('copyDua_rabbana_goodness')),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.byKey(const ValueKey('copyDua_rabbana_goodness')));
      await tester.pumpAndSettle();

      expect(copiedText, isNotNull);
      expect(copiedText, contains(l10n.duaRabbanaGoodnessArabic));
      expect(copiedText, contains(l10n.duaRabbanaGoodnessMeaning));
      expect(find.text(l10n.duaCopied), findsOneWidget);

      // Search with unmatched query -> shows empty state
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('duasSearchField')),
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(
        find.byKey(const ValueKey('duasSearchField')),
        'zzzznotfound',
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.duasNoResults), findsOneWidget);

      // Clear search restores results
      await tester.tap(find.byKey(const ValueKey('duasClearSearchButton')));
      await tester.pumpAndSettle();
      expect(find.text(l10n.duasNoResults), findsNothing);
    },
  );
}
