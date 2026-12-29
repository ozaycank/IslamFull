import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/features/activity/application/activity_provider.dart';
import 'package:islamfull/features/shell/presentation/screens/app_shell_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildShellApp(Locale locale) {
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) => AppShellScreen(
            navigationShell: navigationShell,
          ),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/home',
                  builder: (_, __) => const Center(child: Text('BRANCH_HOME')),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/prayer',
                  builder: (_, __) =>
                      const Center(child: Text('BRANCH_PRAYER')),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/quran',
                  builder: (_, __) => const Center(child: Text('BRANCH_QURAN')),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/activity',
                  builder: (_, __) =>
                      const Center(child: Text('BRANCH_ACTIVITY')),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/menu',
                  builder: (_, __) => const Center(child: Text('BRANCH_MENU')),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    return ProviderScope(
      overrides: [
        quranActivityBridgeProvider.overrideWithValue(null),
      ],
      child: MaterialApp.router(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: router,
      ),
    );
  }

  testWidgets('renders 5 localized tabs and switches branches cleanly',
      (tester) async {
    await tester.pumpWidget(buildShellApp(const Locale('tr')));
    await tester.pumpAndSettle();

    final l10n = AppLocalizations.of(
      tester.element(find.byType(AppShellScreen)),
    )!;

    expect(find.text('BRANCH_HOME'), findsOneWidget);
    expect(find.text(l10n.navHome), findsOneWidget);
    expect(find.text(l10n.navPrayer), findsOneWidget);
    expect(find.text(l10n.navQuran), findsOneWidget);
    expect(find.text(l10n.navActivity), findsOneWidget);
    expect(find.text(l10n.navMenu), findsOneWidget);

    await tester.tap(find.text(l10n.navQuran));
    await tester.pumpAndSettle();
    expect(find.text('BRANCH_QURAN'), findsOneWidget);

    await tester.tap(find.text(l10n.navMenu));
    await tester.pumpAndSettle();
    expect(find.text('BRANCH_MENU'), findsOneWidget);
  });

  testWidgets('supports Arabic RTL navigation bar cleanly', (tester) async {
    await tester.pumpWidget(buildShellApp(const Locale('ar')));
    await tester.pumpAndSettle();

    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });
}
