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

  testWidgets('displays Turkish source description in Turkish locale', (
    tester,
  ) async {
    await tester.pumpWidget(buildScreen(const Locale('tr')));
    await tester.pumpAndSettle();

    expect(find.text('Kur’an kaynakları ve atıflar'), findsOneWidget);
    expect(find.text('Türkçe meal'), findsOneWidget);
    expect(find.textContaining('Rowad Tercüme Merkezi Ekibi'), findsOneWidget);
    expect(find.textContaining('V1.0.4'), findsWidgets);
    expect(find.text('QuranEnc.com meal sayfasını aç'), findsOneWidget);
    expect(find.text('Yeniden yayımlama koşullarını aç'), findsOneWidget);
    expect(find.text('Turkish translation'), findsNothing);
    expect(find.text('Open translation page on QuranEnc.com'), findsNothing);
  });

  testWidgets('displays English source description in English locale', (
    tester,
  ) async {
    await tester.pumpWidget(buildScreen(const Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Quran sources and attributions'), findsOneWidget);
    expect(find.text('Turkish translation'), findsOneWidget);
    expect(
      find.textContaining('Rowwad Translation Center team'),
      findsOneWidget,
    );
    expect(find.textContaining('V1.0.4'), findsWidgets);
    expect(find.text('Open translation page on QuranEnc.com'), findsOneWidget);
    expect(find.text('View republishing policy'), findsOneWidget);
    expect(find.text('Türkçe meal'), findsNothing);
    expect(find.text('QuranEnc.com meal sayfasını aç'), findsNothing);
  });

  testWidgets('preserves Arabic source description in Arabic locale', (
    tester,
  ) async {
    await tester.pumpWidget(buildScreen(const Locale('ar')));
    await tester.pumpAndSettle();

    expect(find.text('مصادر القرآن والإسناد'), findsOneWidget);
    expect(find.text('الترجمة التركية'), findsOneWidget);
    expect(find.textContaining('فريق مركز رواد للترجمة'), findsOneWidget);
    expect(find.textContaining('V1.0.4'), findsWidgets);
    expect(find.text('فتح صفحة الترجمة على QuranEnc.com'), findsOneWidget);
    expect(find.text('عرض سياسة إعادة النشر'), findsOneWidget);
  });
}
