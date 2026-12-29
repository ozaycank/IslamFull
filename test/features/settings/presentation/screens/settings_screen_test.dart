import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/core/services/local_notification_service.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/core/theme/theme_provider.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/asr_convention.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/prayer_calculation_method.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import 'package:islamfull/features/prayer/shared/domain/errors/prayer_failure.dart';
import 'package:islamfull/features/settings/application/providers/language_settings_notifier.dart';
import 'package:islamfull/features/settings/application/providers/notification_settings_provider.dart';
import 'package:islamfull/features/settings/application/providers/prayer_settings_notifier.dart';
import 'package:islamfull/features/settings/application/states/prayer_settings_state.dart';
import 'package:islamfull/features/settings/presentation/screens/settings_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _ThrowingStorage extends SecureStorageService {
  @override
  Future<String?> read({required String key}) async =>
      throw Exception('storage unavailable');

  @override
  Future<void> write({required String key, required String value}) async =>
      throw Exception('storage unavailable');

  @override
  Future<void> delete({required String key}) async =>
      throw Exception('storage unavailable');
}

class _StubNotificationSettingsNotifier extends NotificationSettingsNotifier {
  final NotificationSettingsState initial;

  _StubNotificationSettingsNotifier(this.initial);

  @override
  NotificationSettingsState build() => initial;
}

class _StubLocationNotifier extends LocationNotifier {
  @override
  LocationState build() => const LocationState();
}

class _StubPrayerSettingsNotifier extends PrayerSettingsNotifier {
  final PrayerSettingsState initial;

  _StubPrayerSettingsNotifier(this.initial);

  @override
  PrayerSettingsState build() => initial;
}

class _StubThemeModeNotifier extends ThemeModeNotifier {
  @override
  ThemeMode build() => ThemeMode.system;
}

class _StubLanguageNotifier extends LanguageSettingsNotifier {
  final Locale locale;

  _StubLanguageNotifier(this.locale);

  @override
  LanguageState build() => LanguageState(locale);
}

class _StubConsentNotifier extends ReligiousProgressConsentNotifier {
  final bool granted;

  _StubConsentNotifier({required this.granted});

  @override
  ReligiousProgressConsentState build() =>
      ReligiousProgressConsentState(granted: granted);
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  Widget buildSettingsApp({
    required Locale locale,
    required NotificationSettingsState notificationState,
    required PrayerSettingsState prayerSettingsState,
    bool consentGranted = false,
  }) {
    final router = GoRouter(
      initialLocation: AppRoutes.settings,
      routes: [
        GoRoute(
          path: AppRoutes.settings,
          builder: (_, __) => const SettingsScreen(),
        ),
        GoRoute(
          path: AppRoutes.privacy,
          builder: (_, __) => const Scaffold(
            body: Center(child: Text('PRIVACY_ROUTE_OPENED')),
          ),
        ),
      ],
    );

    return ProviderScope(
      overrides: [
        notificationSettingsProvider.overrideWith(
          () => _StubNotificationSettingsNotifier(notificationState),
        ),
        locationNotifierProvider.overrideWith(_StubLocationNotifier.new),
        prayerSettingsNotifierProvider.overrideWith(
          () => _StubPrayerSettingsNotifier(prayerSettingsState),
        ),
        themeModeProvider.overrideWith(_StubThemeModeNotifier.new),
        languageSettingsNotifierProvider.overrideWith(
          () => _StubLanguageNotifier(locale),
        ),
        religiousProgressConsentProvider.overrideWith(
          () => _StubConsentNotifier(granted: consentGranted),
        ),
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

  testWidgets(
    'localizes calculation method descriptions and never exposes raw desc_diyar_turk or raw failure message',
    (tester) async {
      await tester.pumpWidget(
        buildSettingsApp(
          locale: const Locale('tr'),
          notificationState: const NotificationSettingsState(
            isLoaded: true,
            platformSupported: true,
            masterEnabled: true,
          ),
          prayerSettingsState: const PrayerSettingsState(
            isLoading: false,
            failure: PrayerCalculationFailure('INTERNAL_RAW_EXCEPTION_TEXT'),
            selectedMethodId: 'diyanet',
            selectedAsrConventionId: AsrConvention.singleShadowId,
            selectedHighLatStrategy: HighLatitudeStrategy.nightMiddle,
            availableMethods: [
              PrayerCalculationMethod(
                id: 'diyanet',
                name: 'Diyanet',
                description: 'desc_diyar_turk',
              ),
              PrayerCalculationMethod(
                id: 'mwl',
                name: 'MWL',
                description: 'desc_mwl',
              ),
            ],
            availableAsrConventions: [
              AsrConvention.singleShadow,
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(SettingsScreen)),
      )!;

      // Scroll to prayer calculation section
      await tester.scrollUntilVisible(
        find.text(l10n.prayerCalculationTitle),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      // Localized save failure banner is shown; raw technical string is NOT shown.
      expect(find.text(l10n.settingsSaveFailed), findsOneWidget);
      expect(find.text('INTERNAL_RAW_EXCEPTION_TEXT'), findsNothing);

      // Open calculation method picker and verify localized description
      await tester.tap(find.text(l10n.calculationMethodLabel));
      await tester.pumpAndSettle();

      expect(find.text(l10n.descDiyarTurk), findsOneWidget);
      expect(find.text('desc_diyar_turk'), findsNothing);
      expect(find.text('desc_mwl'), findsNothing);
    },
  );

  testWidgets(
    'enabling Activity Reminder without religious progress consent redirects to Privacy screen',
    (tester) async {
      await tester.pumpWidget(
        buildSettingsApp(
          locale: const Locale('en'),
          consentGranted: false,
          notificationState: const NotificationSettingsState(
            isLoaded: true,
            platformSupported: true,
            masterEnabled: true,
            activityReminderEnabled: false,
          ),
          prayerSettingsState: const PrayerSettingsState(isLoading: false),
        ),
      );
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(SettingsScreen)),
      )!;

      await tester.scrollUntilVisible(
        find.text(l10n.activityReminderEnabled),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(l10n.activityReminderEnabled));
      await tester.pumpAndSettle();

      expect(find.text('PRIVACY_ROUTE_OPENED'), findsOneWidget);
    },
  );

  test(
    'NotificationSettingsNotifier settles to isLoaded true even when storage throws',
    () async {
      await getIt.reset();
      getIt.registerSingleton<SecureStorageService>(_ThrowingStorage());
      getIt.registerSingleton<LocalNotificationService>(
        LocalNotificationService(),
      );

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(notificationSettingsProvider);
      await pumpEventQueue();

      final state = container.read(notificationSettingsProvider);
      expect(state.isLoaded, isTrue);
      expect(state.masterEnabled, isFalse);
    },
  );
}
