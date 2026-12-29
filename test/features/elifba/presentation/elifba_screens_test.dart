import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/elifba/application/elifba_progress_provider.dart';
import 'package:islamfull/features/elifba/domain/elifba_models.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_hub_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_lesson_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_practice_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_sources_screen.dart';
import 'package:islamfull/features/elifba/presentation/widgets/elifba_arabic_text.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _InMemorySecureStorage extends SecureStorageService {
  final Map<String, String> values = {};

  @override
  Future<void> write({required String key, required String value}) async {
    values[key] = value;
  }

  @override
  Future<String?> read({required String key}) async => values[key];

  @override
  Future<void> delete({required String key}) async {
    values.remove(key);
  }
}

void main() {
  late _InMemorySecureStorage storage;

  setUp(() async {
    await getIt.reset();
    storage = _InMemorySecureStorage();
    getIt.registerSingleton<SecureStorageService>(storage);
  });

  tearDown(() async {
    await getIt.reset();
  });

  Widget wrapScreen(
    Widget child, {
    Locale locale = const Locale('tr'),
    double textScale = 1.0,
    Size surfaceSize = const Size(420, 800),
  }) {
    return ProviderScope(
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
            size: surfaceSize,
            textScaler: TextScaler.linear(textScale),
          ),
          child: child,
        ),
      ),
    );
  }

  testWidgets('ElifbaHubScreen renders in TR, EN, and Arabic RTL cleanly',
      (tester) async {
    // Turkish
    await tester.pumpWidget(
      wrapScreen(const ElifbaHubScreen(), locale: const Locale('tr')),
    );
    await tester.pumpAndSettle();
    expect(find.text('ElifBa'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Öğrenme Bölümleri'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Öğrenme Bölümleri'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // English
    await tester.pumpWidget(
      wrapScreen(const ElifbaHubScreen(), locale: const Locale('en')),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Learning Modules'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Learning Modules'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Arabic RTL
    await tester.pumpWidget(
      wrapScreen(const ElifbaHubScreen(), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();
    expect(find.text('ألف باء'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('ألف باء'))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'ElifbaLessonScreen opens letter detail sheet, preserves Arabic RTL inside TR, and marks completion',
      (tester) async {
    await storage.setReligiousProgressConsent(true);

    await tester.pumpWidget(
      wrapScreen(
        const ElifbaLessonScreen(moduleId: ElifbaModuleId.letters),
        locale: const Locale('tr'),
      ),
    );
    await tester.pumpAndSettle();

    // Arabic specimens explicitly stay RTL even in LTR Turkish UI
    final arabicWidgets = tester.widgetList<ElifbaArabicText>(
      find.byType(ElifbaArabicText),
    );
    expect(arabicWidgets, isNotEmpty);
    final firstText = tester.widget<Text>(
      find.descendant(
        of: find.byType(ElifbaArabicText).first,
        matching: find.byType(Text),
      ),
    );
    expect(firstText.textDirection, TextDirection.rtl);

    // Tap letter 'Be' to inspect its detail bottom sheet
    await tester.scrollUntilVisible(
      find.text('Be'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Be'));
    await tester.pumpAndSettle();
    expect(find.text('Konuma Göre Yazılış Biçimleri'), findsOneWidget);

    // Close bottom sheet
    Navigator.of(tester.element(find.text('Konuma Göre Yazılış Biçimleri')))
        .pop();
    await tester.pumpAndSettle();

    // Mark lesson completed and verify persistence
    await tester.scrollUntilVisible(
      find.text('Dersi tamamlandı işaretle'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dersi tamamlandı işaretle'));
    await tester.pumpAndSettle();

    expect(find.text('Ders tamamlandı'), findsOneWidget);
    expect(
      storage.values[SecureStorageService.keyElifbaProgress],
      contains('letters_alphabet'),
    );

    // Navigate to Lesson 2 inside the same module
    await tester.scrollUntilVisible(
      find.text('Sonraki Ders'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sonraki Ders'));
    await tester.pumpAndSettle();
    expect(find.text('Birbirine Benzeyen Harfler'), findsOneWidget);
  });

  testWidgets(
      'ElifbaPracticeScreen gives gentle retry feedback on wrong choice and records completion',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [Locale('en')],
          locale: Locale('en'),
          home: ElifbaPracticeScreen(moduleId: ElifbaModuleId.letters),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Question 1 asks for Ba; tap Ta first to verify gentle retry feedback
    await tester.tap(find.text('Ta'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.textContaining('Not quite yet'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.textContaining('Not quite yet'),
      findsOneWidget,
    );

    // Now tap the correct answer Ba
    await tester.scrollUntilVisible(
      find.text('Ba'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Ba'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Well done! That is the right match.'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text('Well done! That is the right match.'),
      findsOneWidget,
    );

    // Step through remaining 4 questions
    const remainingAnswers = ['Jim', 'Shin', 'Qaf', 'Dhal'];
    for (final answer in remainingAnswers) {
      await tester.scrollUntilVisible(
        find.text('Next'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text(answer),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(answer));
      await tester.pumpAndSettle();
    }

    await tester.scrollUntilVisible(
      find.text('Complete Practice'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Complete Practice'));
    await tester.pumpAndSettle();

    expect(find.text('Practice Completed'), findsOneWidget);
    expect(
      container
          .read(elifbaProgressProvider)
          .progress
          .isPracticeCompleted(ElifbaModuleId.letters),
      isTrue,
    );
  });

  testWidgets(
      'ElifBa screens remain overflow-free on narrow screens with 2x text scale',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final screen in const <Widget>[
      ElifbaHubScreen(),
      ElifbaLessonScreen(moduleId: ElifbaModuleId.madd),
      ElifbaLessonScreen(moduleId: ElifbaModuleId.forms),
      ElifbaPracticeScreen(moduleId: ElifbaModuleId.harakat),
      ElifbaSourcesScreen(),
    ]) {
      await tester.pumpWidget(
        wrapScreen(
          screen,
          locale: const Locale('tr'),
          textScale: 2.0,
          surfaceSize: const Size(320, 640),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
