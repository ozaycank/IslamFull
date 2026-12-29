import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/core/theme/dark_theme.dart';
import 'package:islamfull/core/theme/light_theme.dart';
import 'package:islamfull/features/splash/presentation/splash_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

void main() {
  Widget buildSplashApp({
    required ThemeMode themeMode,
    Locale locale = const Locale('en'),
    double textScale = 1.0,
    Size surfaceSize = const Size(390, 844),
  }) {
    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (_, __) => MediaQuery(
            data: MediaQueryData(
              size: surfaceSize,
              textScaler: TextScaler.linear(textScale),
            ),
            child: const SplashScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (_, __) => const Scaffold(
            body: Center(child: Text('HOME_REACHED')),
          ),
        ),
      ],
    );

    return MaterialApp.router(
      locale: locale,
      themeMode: themeMode,
      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }

  testWidgets('applies dark contrast scrim in Dark Mode and navigates to Home',
      (tester) async {
    await tester.pumpWidget(buildSplashApp(themeMode: ThemeMode.dark));
    await tester.pump();
    expect(find.byKey(const Key('splash_dark_scrim')), findsOneWidget);
    expect(find.byType(SafeArea), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
    expect(find.text('HOME_REACHED'), findsOneWidget);
  });

  testWidgets('omits dark contrast scrim in Light Mode and navigates to Home',
      (tester) async {
    await tester.pumpWidget(buildSplashApp(themeMode: ThemeMode.light));
    await tester.pump();
    expect(find.byKey(const Key('splash_dark_scrim')), findsNothing);
    expect(find.byType(SafeArea), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
    expect(find.text('HOME_REACHED'), findsOneWidget);
  });

  testWidgets('remains overflow-free at 2.0x text scale on compact screens',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      buildSplashApp(
        themeMode: ThemeMode.dark,
        locale: const Locale('tr'),
        textScale: 2.0,
        surfaceSize: const Size(320, 568),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();
    expect(find.text('HOME_REACHED'), findsOneWidget);
  });
}
