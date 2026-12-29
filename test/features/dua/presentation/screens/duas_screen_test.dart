import 'package:flutter/material.dart';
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
}
