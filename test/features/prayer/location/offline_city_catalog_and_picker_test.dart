import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/core/di/injection_container.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/asr_convention.dart';
import 'package:islamfull/features/prayer/calculation_methods/domain/entities/prayer_calculation_method.dart';
import 'package:islamfull/features/prayer/location/application/providers/location_notifier.dart';
import 'package:islamfull/features/prayer/location/domain/data/offline_city_catalog.dart';
import 'package:islamfull/features/prayer/location/domain/entities/prayer_location.dart';
import 'package:islamfull/features/prayer/location/domain/interfaces/location_service.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import 'package:islamfull/features/prayer/shared/infrastructure/datasources/prayer_local_data_source.dart';
import 'package:islamfull/features/settings/presentation/widgets/city_picker_sheet.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

class _PlaceholderGeocodingLocationService implements LocationService {
  @override
  Future<Result<PrayerLocation, LocationFailure>> getCurrentLocation() async {
    return const ResultFailure(LocationFailure('unused'));
  }

  @override
  Future<PrayerLocation> refreshSavedLocationName(
    PrayerLocation location,
  ) async =>
      location;

  @override
  Future<Result<PrayerLocation, LocationFailure>> resolveManualLocation(
    double latitude,
    double longitude,
  ) async {
    // Simulates Web / offline behavior where platform reverse-geocoding fails
    // and returns the generic placeholder labels while timezone still resolves.
    return Success(
      PrayerLocation(
        latitude: latitude,
        longitude: longitude,
        cityName: 'Current Location',
        countryName: 'Unknown',
        timezoneIdentifier: 'Europe/Istanbul',
      ),
    );
  }
}

class _InMemoryPrayerLocalDataSource implements PrayerLocalDataSource {
  PrayerLocation? saved;

  @override
  Future<PrayerLocation?> getSelectedLocation() async => saved;

  @override
  Future<void> saveSelectedLocation(PrayerLocation location) async {
    saved = location;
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

void main() {
  group('OfflineCityCatalog', () {
    test('contains all 81 Turkish provinces with unique IDs and valid bounds',
        () {
      final ids = OfflineCityCatalog.entries.map((e) => e.id).toSet();
      expect(ids.length, OfflineCityCatalog.entries.length);

      final provinces = OfflineCityCatalog.entries
          .where((e) => e.isTurkey && e.administrativeArea == null)
          .toList();
      expect(provinces.length, 81);

      for (final province in provinces) {
        expect(province.latitude, inInclusiveRange(35.0, 43.0));
        expect(province.longitude, inInclusiveRange(25.0, 45.0));
      }
    });

    test(
      'resolves Aktuzla (Malazgirt, Muş), Istanbul, and Muş offline, and refuses distant bogus coordinates',
      () {
        // Malazgirt district center resolves to Malazgirt, Muş, Türkiye
        final malazgirtCenter =
            OfflineCityCatalog.findNearest(39.1469, 42.5336);
        expect(malazgirtCenter, isNotNull);
        expect(malazgirtCenter!.name, 'Malazgirt');
        expect(malazgirtCenter.administrativeArea, 'Muş');
        expect(malazgirtCenter.countryName, 'Türkiye');

        // User's village coordinates (Aktuzla Köyü, between Malazgirt and Bulanık centers)
        // resolve cleanly to Muş, Türkiye via the nearest Muş district center.
        final aktuzla = OfflineCityCatalog.findNearest(39.329200, 42.289504);
        expect(aktuzla, isNotNull);
        expect(aktuzla!.administrativeArea, 'Muş');
        expect(aktuzla.countryName, 'Türkiye');

        // Istanbul onboarding preset
        final istanbul = OfflineCityCatalog.findNearest(41.0082, 28.9784);
        expect(istanbul, isNotNull);
        expect(istanbul!.name, 'İstanbul');
        expect(istanbul.countryName, 'Türkiye');

        // Muş provincial center
        final mus = OfflineCityCatalog.findNearest(38.7432, 41.5064);
        expect(mus, isNotNull);
        expect(mus!.name, 'Muş');
        expect(mus.countryName, 'Türkiye');

        // Bogus Chrome desktop IP geolocation in South Africa must NOT be mislabeled
        final southAfrica =
            OfflineCityCatalog.findNearest(-27.9777, 26.7383);
        expect(southAfrica, isNull);
      },
    );

    test('searches Turkish, English, and Arabic names without accent sensitivity',
        () {
      final musMatches = OfflineCityCatalog.search('mus');
      expect(musMatches.any((c) => c.id == 'tr_49_mus'), isTrue);
      expect(musMatches.any((c) => c.id == 'tr_49_malazgirt'), isTrue);

      final malazgirt = OfflineCityCatalog.search('malazgirt');
      expect(malazgirt.single.id, 'tr_49_malazgirt');

      final istanbul = OfflineCityCatalog.search('istanbul');
      expect(istanbul.any((c) => c.id == 'tr_34_istanbul'), isTrue);

      final makkahAr = OfflineCityCatalog.search('مكة');
      expect(makkahAr.any((c) => c.id == 'sa_makkah'), isTrue);
    });
  });

  group('LocationNotifier.setNamedLocation', () {
    setUp(() async {
      await getIt.reset();
    });

    tearDown(() async {
      await getIt.reset();
    });

    test(
      'preserves chosen city, district, and country even when platform reverse geocoding fails',
      () async {
        final storage = _InMemoryPrayerLocalDataSource();
        getIt.registerSingleton<LocationService>(
          _PlaceholderGeocodingLocationService(),
        );
        getIt.registerSingleton<PrayerLocalDataSource>(storage);

        final container = ProviderContainer();
        addTearDown(container.dispose);

        final savedOk = await container
            .read(locationNotifierProvider.notifier)
            .setNamedLocation(
              latitude: 39.1469,
              longitude: 42.5336,
              cityName: 'Malazgirt',
              administrativeArea: 'Muş',
              countryName: 'Türkiye',
            );

        expect(savedOk, isTrue);
        final saved = container.read(locationNotifierProvider).location!;
        expect(saved.cityName, 'Malazgirt');
        expect(saved.administrativeArea, 'Muş');
        expect(saved.countryName, 'Türkiye');
        expect(saved.timezoneIdentifier, 'Europe/Istanbul');
        expect(storage.saved?.cityName, 'Malazgirt');
      },
    );
  });

  group('CityPickerSheet widget', () {
    testWidgets('searches Malazgirt offline and selects it cleanly',
        (tester) async {
      OfflineCityEntry? selected;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('tr'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: CityPickerSheet(
              onSelect: (city) async {
                selected = city;
                return true;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('cityPickerSearchField')),
        'malazgirt',
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('cityPickerItem_tr_49_malazgirt')),
        findsOneWidget,
      );
      expect(find.text('Malazgirt'), findsOneWidget);
      expect(find.text('Muş, Türkiye'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey('cityPickerItem_tr_49_malazgirt')),
      );
      await tester.pumpAndSettle();

      expect(selected?.id, 'tr_49_malazgirt');
    });
  });
}
