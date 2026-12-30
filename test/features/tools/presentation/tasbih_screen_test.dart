import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/menu/application/preferences_provider.dart';
import 'package:islamfull/features/tools/presentation/tasbih_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _FakePreferencesNotifier extends PreferencesNotifier {
  @override
  PreferencesState build() {
    return const PreferencesState(
      hapticFeedbackEnabled: false,
    );
  }
}

Widget _buildTestApp(Locale locale) {
  return ProviderScope(
    overrides: [
      preferencesProvider.overrideWith(
        _FakePreferencesNotifier.new,
      ),
    ],
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const TasbihScreen(),
    ),
  );
}

void main() {
  testWidgets(
    'displays localized English tabs and digital counter instruction',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(const Locale('en')),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Digital'),
        findsOneWidget,
      );

      expect(
        find.text('Physical Tasbih'),
        findsOneWidget,
      );

      expect(
        find.text('Tap to increment the counter'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'displays localized reset confirmation',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(const Locale('en')),
      );

      await tester.pumpAndSettle();

      await tester.tap(
        find.byTooltip('Reset'),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Are you sure you want to reset the count?'),
        findsOneWidget,
      );

      expect(
        find.text('Cancel'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'displays translated Arabic tab labels',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(const Locale('ar')),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('السبحة الرقمية'),
        findsOneWidget,
      );

      expect(
        find.text('السبحة التقليدية'),
        findsOneWidget,
      );

      expect(
        find.text('اضغط لزيادة العدّاد'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'displays localized physical tasbih progress',
    (tester) async {
      await tester.pumpWidget(
        _buildTestApp(const Locale('en')),
      );

      await tester.pumpAndSettle();

      await tester.tap(
        find.text('Physical Tasbih'),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Start / Imamah'),
        findsOneWidget,
      );

      expect(
        find.text('Scroll down to move the beads'),
        findsOneWidget,
      );

      await tester.drag(
        find.byType(ListWheelScrollView),
        const Offset(0, -80),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('SubhanAllah (1/33)'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'supports dhikr presets, target switching, round completion, decrement undo, and per-preset counts',
    (tester) async {
      await tester.pumpWidget(_buildTestApp(const Locale('en')));
      await tester.pumpAndSettle();

      // Switch to SubhanAllah preset -> displays RTL Arabic phrase
      await tester.tap(find.byKey(const ValueKey('tasbihPreset_subhanallah')));
      await tester.pumpAndSettle();
      expect(find.text('سُبْحَانَ اللَّهِ'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('سُبْحَانَ اللَّهِ'))),
        TextDirection.rtl,
      );

      // Increment twice then decrement once -> total is 1
      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihTapCircle')),
      );
      await tester.tap(find.byKey(const ValueKey('tasbihTapCircle')));
      await tester.tap(find.byKey(const ValueKey('tasbihTapCircle')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 2'), findsOneWidget);

      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihDecrementButton')),
      );
      await tester.tap(find.byKey(const ValueKey('tasbihDecrementButton')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 1'), findsOneWidget);

      // Switch to Alhamdulillah (starts at 0), then back to SubhanAllah (preserved at 1)
      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihPreset_alhamdulillah')),
      );
      await tester.tap(
        find.byKey(const ValueKey('tasbihPreset_alhamdulillah')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Total: 0'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('tasbihPreset_subhanallah')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 1'), findsOneWidget);

      // Switch target from 33 to 99
      await tester.tap(find.byKey(const ValueKey('tasbihTarget_99')));
      await tester.pumpAndSettle();
      expect(find.text('Goal: 99'), findsOneWidget);

      // Switch back to 33 and complete first round (32 more taps = 33 total)
      await tester.tap(find.byKey(const ValueKey('tasbihTarget_33')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihTapCircle')),
      );
      for (var i = 0; i < 32; i++) {
        await tester.tap(find.byKey(const ValueKey('tasbihTapCircle')));
      }
      await tester.pumpAndSettle();
      expect(find.text('1 round completed'), findsOneWidget);
      expect(find.text('Total: 33'), findsOneWidget);
    },
  );

  testWidgets(
    'supports independent Salavat counter, permanent total preservation across session resets and restarts, and custom target settings',
    (tester) async {
      await getIt.reset();
      final storage = _InMemoryTestSecureStorage();
      getIt.registerSingleton<SecureStorageService>(storage);
      addTearDown(() async {
        await getIt.reset();
      });

      await tester.pumpWidget(_buildTestApp(const Locale('en')));
      await tester.pumpAndSettle();

      // Increment normal dhikr once first.
      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihTapCircle')),
      );
      await tester.tap(find.byKey(const ValueKey('tasbihTapCircle')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 1'), findsOneWidget);

      // Switch to Salavat Counter mode inside Digital tab.
      await tester.ensureVisible(
        find.byKey(const ValueKey('tasbihModeSalavat')),
      );
      await tester.tap(find.byKey(const ValueKey('tasbihModeSalavat')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('salavatLifetimeCard')), findsOneWidget);
      expect(
        find.text(
          'اللَّهُمَّ صَلِّ عَلَى سَيِّدِنَا مُحَمَّدٍ وَعَلَى آلِ سَيِّدِنَا مُحَمَّدٍ',
        ),
        findsOneWidget,
      );

      // Open Salavat Settings sheet and configure custom target = 3.
      await tester.ensureVisible(
        find.byKey(const ValueKey('salavatSettingsButton')),
      );
      await tester.tap(find.byKey(const ValueKey('salavatSettingsButton')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('salavatCustomTargetField')),
        '0',
      );
      await tester.tap(
        find.byKey(const ValueKey('salavatApplyCustomTargetButton')),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid positive number between 1 and 1,000,000.'),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const ValueKey('salavatCustomTargetField')),
        '3',
      );
      await tester.tap(
        find.byKey(const ValueKey('salavatApplyCustomTargetButton')),
      );
      await tester.pumpAndSettle();

      // Tap Salavat circle 3 times -> reaches target without resetting.
      await tester.ensureVisible(
        find.byKey(const ValueKey('salavatTapCircle')),
      );
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.byKey(const ValueKey('salavatTapCircle')));
      }
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('salavatTargetReachedBadge')),
        findsOneWidget,
      );
      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatSessionCountValue')),
            )
            .data,
        '3',
      );
      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatLifetimeTotalValue')),
            )
            .data,
        '3',
      );

      // Reset Salavat session -> session resets to 0, permanent total stays 3!
      await tester.ensureVisible(
        find.byKey(const ValueKey('salavatResetSessionButton')),
      );
      await tester.tap(find.byKey(const ValueKey('salavatResetSessionButton')));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('permanent total Salavat count will remain'),
        findsOneWidget,
      );
      await tester.tap(
        find.byKey(const ValueKey('salavatConfirmResetSessionButton')),
      );
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatSessionCountValue')),
            )
            .data,
        '0',
      );
      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatLifetimeTotalValue')),
            )
            .data,
        '3',
      );

      // Tap once more -> session 1, permanent total 4.
      await tester.ensureVisible(
        find.byKey(const ValueKey('salavatTapCircle')),
      );
      await tester.tap(find.byKey(const ValueKey('salavatTapCircle')));
      await tester.pumpAndSettle();

      // Switch back to Dhikr Counter -> normal dhikr count is untouched (still 1).
      await tester.ensureVisible(find.byKey(const ValueKey('tasbihModeDhikr')));
      await tester.tap(find.byKey(const ValueKey('tasbihModeDhikr')));
      await tester.pumpAndSettle();
      expect(find.text('Total: 1'), findsOneWidget);

      // Simulate reopening the app with a fresh ProviderScope and same storage.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      await tester.pumpWidget(_buildTestApp(const Locale('en')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('tasbihModeSalavat')));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatSessionCountValue')),
            )
            .data,
        '1',
      );
      expect(
        tester
            .widget<Text>(
              find.byKey(const ValueKey('salavatLifetimeTotalValue')),
            )
            .data,
        '4',
      );
      expect(find.textContaining('Goal: 3'), findsOneWidget);
    },
  );

  testWidgets(
    'renders upgraded physical tasbih cleanly in Light and Dark themes and advances on tap',
    (tester) async {
      for (final themeMode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
        await tester.pumpWidget(
          ProviderScope(
            key: ValueKey(themeMode),
            overrides: [
              preferencesProvider.overrideWith(
                _FakePreferencesNotifier.new,
              ),
            ],
            child: MaterialApp(
              theme: ThemeData.light(useMaterial3: true),
              darkTheme: ThemeData.dark(useMaterial3: true),
              themeMode: themeMode,
              locale: const Locale('tr'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: const TasbihScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Gerçek Tesbih'));
        await tester.pumpAndSettle();

        expect(find.byType(ListWheelScrollView), findsOneWidget);
        expect(
          find.byKey(const ValueKey('physicalTasbihTapArea')),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const ValueKey('physicalTasbihTapArea')));
        await tester.pumpAndSettle();

        expect(find.text('1 / 99'), findsOneWidget);
        expect(find.text('Sübhanallah (1/33)'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}

class _InMemoryTestSecureStorage extends SecureStorageService {
  final Map<String, String> values = <String, String>{};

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
