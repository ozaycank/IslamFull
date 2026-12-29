import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/logging/logger_service.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/routing/app_router.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/elifba/domain/elifba_models.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_hub_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_lesson_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_practice_screen.dart';
import 'package:islamfull/features/elifba/presentation/screens/elifba_sources_screen.dart';
import 'package:islamfull/features/quran/application/providers/quran_progress_provider.dart';
import 'package:islamfull/features/quran/application/providers/quran_provider.dart';
import 'package:islamfull/features/quran/application/states/quran_progress_state.dart';
import 'package:islamfull/features/quran/application/states/quran_state.dart';
import 'package:islamfull/features/quran/domain/entities/revelation_type.dart';
import 'package:islamfull/features/quran/domain/entities/surah.dart';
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

class _FakeQuranNotifier extends QuranNotifier {
  @override
  QuranState build() {
    return const QuranState(
      isLoading: false,
      surahs: [
        Surah(
          number: 1,
          nameArabic: 'الفاتحة',
          nameTransliteration: 'Al-Fatihah',
          nameEnglish: 'The Opening',
          nameTurkish: 'Fâtiha',
          ayahCount: 7,
          revelationType: RevelationType.makkah,
          ayahs: [],
        ),
      ],
      searchQuery: '',
    );
  }
}

class _FakeQuranProgressNotifier extends QuranProgressNotifier {
  @override
  QuranProgressState build() => const QuranProgressState(isLoading: false);
}

class _FakeConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: true);
}

void main() {
  late _InMemorySecureStorage storage;

  setUp(() async {
    await getIt.reset();
    storage = _InMemorySecureStorage();
    getIt.registerSingleton<SecureStorageService>(storage);
    getIt.registerSingleton<LoggerService>(LoggerService());
  });

  tearDown(() async {
    await getIt.reset();
  });

  Widget buildRoutedApp(GoRouter router, {Locale locale = const Locale('tr')}) {
    return ProviderScope(
      overrides: [
        religiousProgressConsentProvider.overrideWith(_FakeConsentNotifier.new),
        quranNotifierProvider.overrideWith(_FakeQuranNotifier.new),
        quranProgressNotifierProvider.overrideWith(
          _FakeQuranProgressNotifier.new,
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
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
      ),
    );
  }

  testWidgets('Info Center opens ElifBa directly via GoRouter', (tester) async {
    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.infoCenter,
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(buildRoutedApp(router));
    await tester.pumpAndSettle();

    final elifbaTile = find.byKey(const ValueKey('infoCenterElifbaTile'));
    await tester.scrollUntilVisible(
      elifbaTile,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(elifbaTile);
    await tester.pumpAndSettle();

    expect(find.byType(ElifbaHubScreen), findsOneWidget);
  });

  testWidgets(
      'Quran Home opens ElifBa in one tap from both AppBar action and entry card',
      (tester) async {
    final router = AppRouter.createRouter(initialLocation: AppRoutes.quran);
    addTearDown(router.dispose);

    await tester.pumpWidget(buildRoutedApp(router));
    await tester.pumpAndSettle();

    // 1-tap AppBar icon button
    expect(find.byKey(const ValueKey('quranElifbaAction')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('quranElifbaAction')));
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaHubScreen), findsOneWidget);

    // Pop back to Quran Home and open via pre-reading entry card
    router.pop();
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('quranElifbaEntryCard')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('quranElifbaEntryCard')));
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaHubScreen), findsOneWidget);
  });

  testWidgets(
      'GoRouter navigates cleanly across ElifBa hub, lessons, practice, sources, and guards invalid module IDs',
      (tester) async {
    final router = AppRouter.createRouter(initialLocation: AppRoutes.elifba);
    addTearDown(router.dispose);

    await tester.pumpWidget(buildRoutedApp(router));
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaHubScreen), findsOneWidget);

    router.push(
      AppRoutes.elifbaLessonPath(
        ElifbaModuleId.harakat,
        lessonId: 'harakat_kasra',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaLessonScreen), findsOneWidget);
    expect(find.text('Esre (Kesra · ◌ِ)'), findsOneWidget);

    router.push(AppRoutes.elifbaPracticePath(ElifbaModuleId.harakat));
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaPracticeScreen), findsOneWidget);

    router.push(AppRoutes.elifbaSources);
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaSourcesScreen), findsOneWidget);

    // Invalid module parameter safely redirects back to /elifba
    router.go('/elifba/lesson/nonexistent_module');
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaHubScreen), findsOneWidget);

    router.go('/elifba/practice/nonexistent_module');
    await tester.pumpAndSettle();
    expect(find.byType(ElifbaHubScreen), findsOneWidget);
  });
}
