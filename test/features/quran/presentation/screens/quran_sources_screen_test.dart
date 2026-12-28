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

  void setTallViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('displays Turkish source descriptions for all three sources in Turkish locale', (
    tester,
  ) async {
    setTallViewport(tester);
    await tester.pumpWidget(buildScreen(const Locale('tr')));
    await tester.pumpAndSettle();

    expect(find.text('Kur’an kaynakları ve atıflar'), findsOneWidget);
    expect(find.text('Arapça Kur’an metni'), findsOneWidget);
    expect(find.textContaining('Tanzil Projesi'), findsOneWidget);
    expect(find.text('Türkçe meal'), findsOneWidget);
    expect(find.textContaining('V1.0.4'), findsNWidgets(2));
    expect(find.text('İngilizce meal'), findsOneWidget);
    expect(find.textContaining('V1.0.22'), findsNWidgets(2));
    expect(find.textContaining('Rowad Tercüme Merkezi Ekibi'), findsNWidgets(2));
    expect(find.text('QuranEnc.com Türkçe meal sayfasını aç'), findsOneWidget);
    expect(find.text('QuranEnc.com İngilizce meal sayfasını aç'), findsOneWidget);
    expect(find.text('Yeniden yayımlama koşullarını aç'), findsNWidgets(2));
    expect(find.text('Turkish translation'), findsNothing);
    expect(find.text('English translation'), findsNothing);
    expect(find.textContaining('Pickthall'), findsNothing);
  });

  testWidgets('displays English source descriptions for all three sources in English locale', (
    tester,
  ) async {
    setTallViewport(tester);
    await tester.pumpWidget(buildScreen(const Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Quran sources and attributions'), findsOneWidget);
    expect(find.text('Arabic Quran text'), findsOneWidget);
    expect(find.textContaining('Tanzil Project'), findsOneWidget);
    expect(find.text('Turkish translation'), findsOneWidget);
    expect(find.textContaining('V1.0.4'), findsNWidgets(2));
    expect(find.text('English translation'), findsOneWidget);
    expect(find.textContaining('V1.0.22'), findsNWidgets(2));
    expect(
      find.textContaining('Rowwad Translation Center team'),
      findsNWidgets(2),
    );
    expect(
      find.text('Open Turkish translation on QuranEnc.com'),
      findsOneWidget,
    );
    expect(
      find.text('Open English translation on QuranEnc.com'),
      findsOneWidget,
    );
    expect(find.text('View republishing policy'), findsNWidgets(2));
    expect(find.text('Türkçe meal'), findsNothing);
    expect(find.text('İngilizce meal'), findsNothing);
    expect(find.textContaining('Pickthall'), findsNothing);
  });

  testWidgets('displays Arabic source descriptions for all three sources in Arabic locale', (
    tester,
  ) async {
    setTallViewport(tester);
    await tester.pumpWidget(buildScreen(const Locale('ar')));
    await tester.pumpAndSettle();

    expect(find.text('مصادر القرآن والإسناد'), findsOneWidget);
    expect(find.text('النص العربي للقرآن'), findsOneWidget);
    expect(find.textContaining('مشروع تنزيل'), findsOneWidget);
    expect(find.text('الترجمة التركية'), findsOneWidget);
    expect(find.textContaining('V1.0.4'), findsNWidgets(2));
    expect(find.text('الترجمة الإنجليزية'), findsOneWidget);
    expect(find.textContaining('V1.0.22'), findsNWidgets(2));
    expect(find.textContaining('فريق مركز رواد للترجمة'), findsNWidgets(2));
    expect(find.text('فتح الترجمة التركية على QuranEnc.com'), findsOneWidget);
    expect(find.text('فتح الترجمة الإنجليزية على QuranEnc.com'), findsOneWidget);
    expect(find.text('عرض سياسة إعادة النشر'), findsNWidgets(2));
    expect(find.textContaining('بيكثال'), findsNothing);
  });
}
