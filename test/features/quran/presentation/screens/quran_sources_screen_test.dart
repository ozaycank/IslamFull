import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/quran/presentation/screens/quran_sources_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildScreen(Locale locale) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const QuranSourcesScreen(),
    );
  }

  testWidgets(
    'displays Turkish source description in Turkish locale',
    (tester) async {
      await tester.pumpWidget(buildScreen(const Locale('tr')));
      await tester.pumpAndSettle();

      expect(find.text('Kur’an kaynakları ve atıflar'), findsOneWidget);
      expect(find.text('Türkçe meal'), findsOneWidget);
      expect(
        find.textContaining('Paketlenen veri kümesinin kaynağı ve çevirmeni'),
        findsOneWidget,
      );
      expect(
        find.text('Quran.com karşılaştırma referansını aç'),
        findsOneWidget,
      );
      expect(find.text('Turkish translation'), findsNothing);
      expect(
        find.text('Open Quran.com comparison reference'),
        findsNothing,
      );
    },
  );

  testWidgets(
    'displays English source description in English locale',
    (tester) async {
      await tester.pumpWidget(buildScreen(const Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('Quran sources and attributions'), findsOneWidget);
      expect(find.text('Turkish translation'), findsOneWidget);
      expect(
        find.textContaining(
          'The provenance and translator or rights holder of the bundled dataset',
        ),
        findsOneWidget,
      );
      expect(
        find.text('Open Quran.com comparison reference'),
        findsOneWidget,
      );
      expect(find.text('Türkçe meal'), findsNothing);
      expect(
        find.text('Quran.com karşılaştırma referansını aç'),
        findsNothing,
      );
    },
  );

  testWidgets(
    'preserves Arabic source description in Arabic locale',
    (tester) async {
      await tester.pumpWidget(buildScreen(const Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('مصادر القرآن والإسناد'), findsOneWidget);
      expect(find.text('الترجمة التركية'), findsOneWidget);
      expect(
        find.text('فتح مرجع المقارنة على Quran.com'),
        findsOneWidget,
      );
    },
  );
}
