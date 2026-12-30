import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/onboarding/application/onboarding_coordinator.dart';
import 'package:islamfull/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/asr_convention.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/prayer_calculation_method.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/application/states/location_state.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import 'package:islamfull/features/prayer/shared/infrastructure/datasources/prayer_local_data_source.dart';
import 'package:islamfull/features/settings/application/providers/language_settings_notifier.dart';
import 'package:islamfull/features/settings/application/providers/notification_settings_provider.dart';
import 'package:islamfull/features/splash/presentation/splash_screen.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _InMemorySecureStorage extends SecureStorageService {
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

  @override
  Future<void> clearAll() async {
    values.clear();
  }
}

class _StubPrayerLocalDataSource implements PrayerLocalDataSource {
  PrayerLocation? savedLocation;

  @override
  Future<PrayerLocation?> getSelectedLocation() async => savedLocation;

  @override
  Future<void> saveSelectedLocation(PrayerLocation location) async {
    savedLocation = location;
  }

  @override
  Future<String?> getSelectedAsrConventionId() async => null;

  @override
  Future<String?> getSelectedCalculationMethodId() async => null;

  @override
  Future<HighLatitudeStrategy> getSelectedHighLatitudeStrategy() async =>
      HighLatitudeStrategy.nightMiddle;

  @override
  Future<List<AsrConvention>> getSupportedAsrConventions() async => const [];

  @override
  Future<List<PrayerCalculationMethod>> getSupportedMethods() async => const [];

  @override
  Future<void> saveSelectedAsrConvention(String conventionId) async {}

  @override
  Future<void> saveSelectedCalculationMethod(String methodId) async {}

  @override
  Future<void> saveSelectedHighLatitudeStrategy(
    HighLatitudeStrategy strategy,
  ) async {}
}

class _FakeLanguageNotifier extends LanguageSettingsNotifier {
  final Locale initialLocale;

  _FakeLanguageNotifier(this.initialLocale);

  @override
  LanguageState build() => LanguageState(initialLocale);

  @override
  Future<void> setLocale(Locale newLocale) async {
    state = LanguageState(newLocale);
  }
}

class _FakeLocationNotifier extends LocationNotifier {
  @override
  LocationState build() => const LocationState();

  @override
  Future<bool> acquireDeviceLocation() async {
    state = state.copyWith(
      status: LocationStatus.success,
      location: () => const PrayerLocation(
        latitude: 41.0082,
        longitude: 28.9784,
        cityName: 'Istanbul',
        countryName: 'Türkiye',
        timezoneIdentifier: 'Europe/Istanbul',
      ),
      failure: () => null,
    );
    return true;
  }

  @override
  Future<bool> setManualCoordinates(double latitude, double longitude) async {
    state = state.copyWith(
      status: LocationStatus.success,
      location: () => PrayerLocation(
        latitude: latitude,
        longitude: longitude,
        cityName: 'Selected City',
        countryName: 'Türkiye',
        timezoneIdentifier: 'Europe/Istanbul',
      ),
      failure: () => null,
    );
    return true;
  }

  @override
  Future<bool> setNamedLocation({
    required double latitude,
    required double longitude,
    required String cityName,
    String? administrativeArea,
    required String countryName,
  }) async {
    state = state.copyWith(
      status: LocationStatus.success,
      location: () => PrayerLocation(
        latitude: latitude,
        longitude: longitude,
        cityName: cityName,
        administrativeArea: administrativeArea,
        countryName: countryName,
        timezoneIdentifier: 'Europe/Istanbul',
      ),
      failure: () => null,
    );
    return true;
  }
}

class _FakeConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: false);

  @override
  Future<bool> grant() async {
    state = const ReligiousProgressConsentState(granted: true);
    return true;
  }
}

class _FakeNotificationNotifier extends NotificationSettingsNotifier {
  @override
  NotificationSettingsState build() => const NotificationSettingsState(
        isLoaded: true,
        platformSupported: true,
        masterEnabled: false,
      );

  @override
  Future<bool> toggleMaster(bool enabled) async {
    state = state.copyWith(masterEnabled: enabled);
    return enabled;
  }
}

void main() {
  late _InMemorySecureStorage storage;
  late _StubPrayerLocalDataSource prayerStorage;

  setUp(() async {
    await getIt.reset();
    storage = _InMemorySecureStorage();
    prayerStorage = _StubPrayerLocalDataSource();
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('OnboardingCoordinator', () {
    test('returns home when SecureStorageService is not registered', () async {
      expect(await OnboardingCoordinator.shouldShowOnboarding(), isFalse);
      expect(await OnboardingCoordinator.resolvePostSplashRoute(), AppRoutes.home);
    });

    test('shows onboarding on truly fresh installation', () async {
      getIt.registerSingleton<SecureStorageService>(storage);
      getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);

      expect(await OnboardingCoordinator.shouldShowOnboarding(), isTrue);
      expect(
        await OnboardingCoordinator.resolvePostSplashRoute(),
        AppRoutes.onboarding,
      );
    });

    test('skips onboarding once marked completed', () async {
      getIt.registerSingleton<SecureStorageService>(storage);
      getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);

      await OnboardingCoordinator.markCompleted();

      expect(await storage.getOnboardingCompleted(), isTrue);
      expect(await OnboardingCoordinator.shouldShowOnboarding(), isFalse);
      expect(
        await OnboardingCoordinator.resolvePostSplashRoute(),
        AppRoutes.home,
      );
    });

    test('skips onboarding for upgrading users who already granted privacy consent',
        () async {
      getIt.registerSingleton<SecureStorageService>(storage);
      getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);
      await storage.setReligiousProgressConsent(true);

      expect(await OnboardingCoordinator.shouldShowOnboarding(), isFalse);
      expect(await storage.getOnboardingCompleted(), isTrue);
    });

    test('skips onboarding for upgrading users who already saved a prayer location',
        () async {
      prayerStorage.savedLocation = const PrayerLocation(
        latitude: 41.0082,
        longitude: 28.9784,
        cityName: 'Istanbul',
        countryName: 'Türkiye',
        timezoneIdentifier: 'Europe/Istanbul',
      );
      getIt.registerSingleton<SecureStorageService>(storage);
      getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);

      expect(await OnboardingCoordinator.shouldShowOnboarding(), isFalse);
      expect(await storage.getOnboardingCompleted(), isTrue);
    });
  });

  group('SplashScreen & OnboardingScreen widget flow', () {
    Widget buildRouterApp({
      required String initialLocation,
      Locale initialLocale = const Locale('en'),
    }) {
      final router = GoRouter(
        initialLocation: initialLocation,
        routes: [
          GoRoute(
            path: AppRoutes.splash,
            builder: (_, __) => const SplashScreen(),
          ),
          GoRoute(
            path: AppRoutes.onboarding,
            builder: (_, __) => const OnboardingScreen(),
          ),
          GoRoute(
            path: AppRoutes.home,
            builder: (_, __) => const Scaffold(
              body: Center(child: Text('HOME_DESTINATION')),
            ),
          ),
        ],
      );

      return ProviderScope(
        overrides: [
          languageSettingsNotifierProvider.overrideWith(
            () => _FakeLanguageNotifier(initialLocale),
          ),
          locationNotifierProvider.overrideWith(_FakeLocationNotifier.new),
          religiousProgressConsentProvider.overrideWith(
            _FakeConsentNotifier.new,
          ),
          notificationSettingsProvider.overrideWith(
            _FakeNotificationNotifier.new,
          ),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final locale = ref.watch(languageSettingsNotifierProvider).locale;
            return MaterialApp.router(
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              routerConfig: router,
            );
          },
        ),
      );
    }

    testWidgets(
      'SplashScreen routes fresh installation to OnboardingScreen',
      (tester) async {
        getIt.registerSingleton<SecureStorageService>(storage);
        getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);

        await tester.pumpWidget(buildRouterApp(initialLocation: AppRoutes.splash));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1300));
        await tester.pumpAndSettle();

        expect(find.byType(OnboardingScreen), findsOneWidget);
        expect(find.text('HOME_DESTINATION'), findsNothing);
      },
    );

    testWidgets(
      'walks through all 4 onboarding steps, configures language/city/consent/notifications, and reaches Home',
      (tester) async {
        getIt.registerSingleton<SecureStorageService>(storage);
        getIt.registerSingleton<PrayerLocalDataSource>(prayerStorage);

        await tester.pumpWidget(
          buildRouterApp(initialLocation: AppRoutes.onboarding),
        );
        await tester.pumpAndSettle();

        // Step 1: Switch language to Turkish
        await tester.tap(find.byKey(const ValueKey('onboardingLanguage_tr')));
        await tester.pumpAndSettle();
        final trL10n = AppLocalizations.of(
          tester.element(find.byType(OnboardingScreen)),
        )!;
        expect(trL10n.localeName, 'tr');
        expect(find.text(trL10n.onboardingWelcomeTitle), findsOneWidget);

        // Step 2: Select offline Istanbul chip
        await tester.tap(find.byKey(const ValueKey('onboardingNextButton')));
        await tester.pumpAndSettle();
        expect(find.text(trL10n.onboardingLocationTitle), findsOneWidget);

        await tester.ensureVisible(
          find.byKey(const ValueKey('onboardingCity_istanbul')),
        );
        await tester.tap(find.byKey(const ValueKey('onboardingCity_istanbul')));
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
        expect(find.textContaining('İstanbul, Türkiye'), findsOneWidget);
        expect(find.textContaining('41.0082'), findsNothing);

        // Step 3: Grant optional local privacy consent
        await tester.tap(find.byKey(const ValueKey('onboardingNextButton')));
        await tester.pumpAndSettle();
        expect(find.text(trL10n.onboardingPrivacyTitle), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('onboardingPrivacyAllowButton')),
        );
        await tester.pumpAndSettle();
        expect(find.text(trL10n.onboardingPrivacyAllowed), findsOneWidget);

        // Step 4: Enable notifications and finish
        await tester.tap(find.byKey(const ValueKey('onboardingNextButton')));
        await tester.pumpAndSettle();
        expect(find.text(trL10n.onboardingNotificationsTitle), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey('onboardingEnableNotificationsButton')),
        );
        await tester.pumpAndSettle();
        expect(
          find.text(trL10n.onboardingNotificationsEnabled),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const ValueKey('onboardingStartButton')));
        await tester.pumpAndSettle();

        expect(find.text('HOME_DESTINATION'), findsOneWidget);
        expect(await storage.getOnboardingCompleted(), isTrue);
      },
    );

    testWidgets('skipping onboarding marks completion and navigates to Home',
        (tester) async {
      getIt.registerSingleton<SecureStorageService>(storage);

      await tester.pumpWidget(
        buildRouterApp(initialLocation: AppRoutes.onboarding),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('onboardingSkipButton')));
      await tester.pumpAndSettle();

      expect(find.text('HOME_DESTINATION'), findsOneWidget);
      expect(await storage.getOnboardingCompleted(), isTrue);
    });

    testWidgets(
      'remains overflow-free in Arabic RTL on compact 320px screen at 2.0x text scale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 568),
              textScaler: TextScaler.linear(2.0),
            ),
            child: buildRouterApp(
              initialLocation: AppRoutes.onboarding,
              initialLocale: const Locale('ar'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          Directionality.of(tester.element(find.byType(OnboardingScreen))),
          TextDirection.rtl,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });
}
