import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
