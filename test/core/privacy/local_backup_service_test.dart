import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/core/privacy/local_backup_service.dart';
import 'package:islamfull/core/privacy/religious_progress_consent_provider.dart';
import 'package:islamfull/core/routing/app_routes.dart';
import 'package:islamfull/core/storage/secure_storage_service.dart';
import 'package:islamfull/features/menu/application/preferences_provider.dart';
import 'package:islamfull/features/menu/presentation/screens/preferences_screen.dart';
import 'package:islamfull/features/menu/presentation/screens/privacy_screen.dart';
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

class _GrantedConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: true);
}

class _DeniedConsentNotifier extends ReligiousProgressConsentNotifier {
  @override
  ReligiousProgressConsentState build() =>
      const ReligiousProgressConsentState(granted: false);
}

class _FakePreferencesNotifier extends PreferencesNotifier {
  @override
  PreferencesState build() => const PreferencesState();
}

void main() {
  late _InMemorySecureStorage storage;

  setUp(() async {
    await getIt.reset();
    storage = _InMemorySecureStorage();
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('LocalBackupService unit tests', () {
    test('refuses export and import when consent is not granted', () async {
      final exportResult = await LocalBackupService.exportLocalProgress(
        storage: storage,
      );
      expect(exportResult.status, LocalBackupExportStatus.consentRequired);

      final importResult = await LocalBackupService.importLocalProgress(
        storage: storage,
        rawJson: '{}',
      );
      expect(importResult.status, LocalBackupImportStatus.consentRequired);
    });

    test('returns empty status when consented user has no saved data yet',
        () async {
      await storage.setReligiousProgressConsent(true);

      final result = await LocalBackupService.exportLocalProgress(
        storage: storage,
      );
      expect(result.status, LocalBackupExportStatus.empty);
      expect(result.jsonPayload, isNull);
    });

    test('round-trips all 6 local religious-progress categories accurately',
        () async {
      await storage.setReligiousProgressConsent(true);
      await storage.writeReligiousProgressData(
        key: SecureStorageService.keyActivityRecords,
        value: jsonEncode({
          '2027-01-10': {'fajr': true},
        }),
      );
      await storage.writeReligiousProgressData(
        key: SecureStorageService.keyQuranLastRead,
        value: jsonEncode({
          'surahNumber': 2,
          'ayahNumber': 255,
          'updatedAt': '2027-01-10T10:00:00.000Z',
        }),
      );
      await storage.writeReligiousProgressData(
        key: SecureStorageService.keyQuranBookmarks,
        value: jsonEncode([
          {'surahNumber': 1, 'ayahNumber': 1},
          {'surahNumber': 36, 'ayahNumber': 1},
        ]),
      );
      await storage.writeReligiousProgressData(
        key: SecureStorageService.keyJourneyReviewedSteps,
        value: jsonEncode(['step_1', 'step_2']),
      );
      await storage.setJourneyLastVisitedStep('step_2');
      await storage.setElifbaProgress(
        jsonEncode({
          'completedLessonIds': ['m1_l1'],
        }),
      );

      final exported = await LocalBackupService.exportLocalProgress(
        storage: storage,
        exportedAt: DateTime.utc(2027, 1, 10, 12, 0),
      );
      expect(exported.status, LocalBackupExportStatus.success);
      expect(exported.categoryCount, 6);
      expect(exported.jsonPayload, isNotNull);

      // Restore into a fresh storage with consent granted
      final restoredStorage = _InMemorySecureStorage();
      await restoredStorage.setReligiousProgressConsent(true);

      final imported = await LocalBackupService.importLocalProgress(
        storage: restoredStorage,
        rawJson: exported.jsonPayload!,
      );
      expect(imported.status, LocalBackupImportStatus.success);
      expect(imported.restoredCategoryCount, 6);

      expect(
        await restoredStorage.readReligiousProgressData(
          key: SecureStorageService.keyJourneyLastVisitedStep,
        ),
        'step_2',
      );
      expect(
        jsonDecode(
          (await restoredStorage.readReligiousProgressData(
            key: SecureStorageService.keyQuranBookmarks,
          ))!,
        ),
        hasLength(2),
      );
    });

    test(
      'atomically rejects malformed backup JSON without overwriting existing valid data',
      () async {
        await storage.setReligiousProgressConsent(true);
        await storage.setJourneyLastVisitedStep('original_step');

        const malformedInputs = <String>[
          '',
          'not-json',
          '{"app":"OtherApp","backupSchemaVersion":1,"data":{"journeyLastVisitedStep":"x"}}',
          '{"app":"IslamFull","backupSchemaVersion":99,"data":{"journeyLastVisitedStep":"x"}}',
          '{"app":"IslamFull","backupSchemaVersion":1,"data":{}}',
          '{"app":"IslamFull","backupSchemaVersion":1,"data":{"journeyLastVisitedStep":"good","quranLastRead":{"surahNumber":999,"ayahNumber":1}}}',
        ];

        for (final bad in malformedInputs) {
          final result = await LocalBackupService.importLocalProgress(
            storage: storage,
            rawJson: bad,
          );
          expect(result.status, LocalBackupImportStatus.invalidFormat);
        }

        expect(
          await storage.getJourneyLastVisitedStep(),
          'original_step',
        );
      },
    );

    test(
      'round-trips salavatCounter, stays backwards compatible with legacy backups without salavatCounter, and never reduces permanent lifetimeTotal',
      () async {
        await storage.setReligiousProgressConsent(true);
        await storage.setJourneyLastVisitedStep('step_1');
        await storage.setSalavatCounterData(
          jsonEncode({
            'version': 1,
            'sessionCount': 15,
            'lifetimeTotal': 240,
            'target': 300,
            'hapticOnTarget': false,
          }),
        );

        final exported = await LocalBackupService.exportLocalProgress(
          storage: storage,
        );
        expect(exported.status, LocalBackupExportStatus.success);
        expect(exported.categoryCount, 2);
        expect(exported.jsonPayload, contains('"salavatCounter"'));

        // Restoring into a fresh storage restores full Salavat state.
        final freshStorage = _InMemorySecureStorage();
        await freshStorage.setReligiousProgressConsent(true);
        final freshImport = await LocalBackupService.importLocalProgress(
          storage: freshStorage,
          rawJson: exported.jsonPayload!,
        );
        expect(freshImport.status, LocalBackupImportStatus.success);
        expect(freshImport.restoredCategoryCount, 2);
        final restoredMap = jsonDecode(
          (await freshStorage.getSalavatCounterData())!,
        ) as Map<String, dynamic>;
        expect(restoredMap['lifetimeTotal'], 240);
        expect(restoredMap['sessionCount'], 15);
        expect(restoredMap['target'], 300);
        expect(restoredMap['hapticOnTarget'], isFalse);

        // Restoring an older backup (without salavatCounter) must NOT wipe
        // existing local permanent Salavat count.
        final legacyBackup = jsonEncode({
          'app': 'IslamFull',
          'backupSchemaVersion': 1,
          'data': {
            'journeyLastVisitedStep': 'step_legacy',
          },
        });
        final legacyImport = await LocalBackupService.importLocalProgress(
          storage: freshStorage,
          rawJson: legacyBackup,
        );
        expect(legacyImport.status, LocalBackupImportStatus.success);
        final afterLegacy = jsonDecode(
          (await freshStorage.getSalavatCounterData())!,
        ) as Map<String, dynamic>;
        expect(afterLegacy['lifetimeTotal'], 240);

        // Restoring a backup with a smaller lifetimeTotal must keep the higher
        // existing permanent lifetime total (monotonic protection).
        final smallerSalavatBackup = jsonEncode({
          'app': 'IslamFull',
          'backupSchemaVersion': 1,
          'data': {
            'salavatCounter': {
              'version': 1,
              'sessionCount': 5,
              'lifetimeTotal': 80,
              'target': 100,
              'hapticOnTarget': true,
            },
          },
        });
        final monotonicImport = await LocalBackupService.importLocalProgress(
          storage: freshStorage,
          rawJson: smallerSalavatBackup,
        );
        expect(monotonicImport.status, LocalBackupImportStatus.success);
        final afterMonotonic = jsonDecode(
          (await freshStorage.getSalavatCounterData())!,
        ) as Map<String, dynamic>;
        expect(afterMonotonic['lifetimeTotal'], 240);
        expect(afterMonotonic['sessionCount'], 5);

        // Malformed salavatCounter payload is rejected atomically.
        final badSalavatBackup = jsonEncode({
          'app': 'IslamFull',
          'backupSchemaVersion': 1,
          'data': {
            'salavatCounter': {
              'sessionCount': -1,
              'lifetimeTotal': -5,
            },
          },
        });
        final badImport = await LocalBackupService.importLocalProgress(
          storage: freshStorage,
          rawJson: badSalavatBackup,
        );
        expect(badImport.status, LocalBackupImportStatus.invalidFormat);
      },
    );
  });

  group('PrivacyScreen backup UI & PreferencesScreen setup guide shortcut', () {
    testWidgets(
      'PrivacyScreen exports backup to clipboard and restores validated JSON backup',
      (tester) async {
        String? clipboardText;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            clipboardText =
                (call.arguments as Map<dynamic, dynamic>)['text'] as String?;
          }
          return null;
        });
        addTearDown(() {
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(SystemChannels.platform, null);
        });

        await storage.setReligiousProgressConsent(true);
        await storage.setJourneyLastVisitedStep('step_intro');
        getIt.registerSingleton<SecureStorageService>(storage);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              religiousProgressConsentProvider.overrideWith(
                _GrantedConsentNotifier.new,
              ),
            ],
            child: const MaterialApp(
              locale: Locale('en'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: PrivacyScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Scroll to Export Backup button and open dialog
        await tester.scrollUntilVisible(
          find.byKey(const ValueKey('privacyExportBackupButton')),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.ensureVisible(
          find.byKey(const ValueKey('privacyExportBackupButton')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('privacyExportBackupButton')),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('privacyCopyBackupJsonButton')),
        );
        await tester.pumpAndSettle();

        expect(clipboardText, isNotNull);
        expect(clipboardText, contains('"app": "IslamFull"'));
        expect(clipboardText, contains('step_intro'));
        expect(
          find.text('Backup JSON copied to clipboard.'),
          findsOneWidget,
        );

        // Open Restore Backup dialog -> invalid payload shows error, valid succeeds
        await tester.ensureVisible(
          find.byKey(const ValueKey('privacyImportBackupButton')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('privacyImportBackupButton')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('privacyImportBackupField')),
          '{bad json',
        );
        await tester.tap(
          find.byKey(const ValueKey('privacyImportBackupConfirmButton')),
        );
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Could not validate this IslamFull JSON backup. Please check the text.',
          ),
          findsOneWidget,
        );

        await tester.enterText(
          find.byKey(const ValueKey('privacyImportBackupField')),
          clipboardText!,
        );
        await tester.tap(
          find.byKey(const ValueKey('privacyImportBackupConfirmButton')),
        );
        await tester.pumpAndSettle();

        expect(
          find.text('1 data category restored successfully.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'PrivacyScreen hides backup buttons when religious progress consent is off',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              religiousProgressConsentProvider.overrideWith(
                _DeniedConsentNotifier.new,
              ),
            ],
            child: const MaterialApp(
              locale: Locale('tr'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: PrivacyScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Yerel Yedekleme ve Geri Yükleme'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(
          find.byKey(const ValueKey('privacyExportBackupButton')),
          findsNothing,
        );
        expect(
          find.text(
            'Yedekleme ve geri yükleme için önce yerel ilerleme saklama iznini açmalısınız.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'PreferencesScreen Open Setup Guide tile navigates to onboarding route',
      (tester) async {
        final router = GoRouter(
          initialLocation: AppRoutes.preferences,
          routes: [
            GoRoute(
              path: AppRoutes.preferences,
              builder: (_, __) => const PreferencesScreen(),
            ),
            GoRoute(
              path: AppRoutes.onboarding,
              builder: (_, __) => const Scaffold(
                body: Center(child: Text('ONBOARDING_REOPENED')),
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              preferencesProvider.overrideWith(_FakePreferencesNotifier.new),
            ],
            child: MaterialApp.router(
              locale: const Locale('en'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              routerConfig: router,
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester
            .tap(find.byKey(const ValueKey('prefReplayOnboardingTile')));
        await tester.pumpAndSettle();

        expect(find.text('ONBOARDING_REOPENED'), findsOneWidget);
      },
    );
  });
}
