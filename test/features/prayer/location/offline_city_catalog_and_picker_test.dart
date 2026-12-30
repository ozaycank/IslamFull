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
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/calculation_method_profile.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/high_latitude_strategy.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/prayer_calculation_config.dart';
import 'package:islamfull/features/prayer/prayer_times/domain/calculators/prayer_calculator.dart';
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

        // Aktuzla Köyü sits on the Muş/Erzurum border (16.9 km from Karaçoban);
        // offline point lookup resolves cleanly to a verified Turkish district
        // within 25 km (never bogus South Africa).
        final aktuzla = OfflineCityCatalog.findNearest(39.329200, 42.289504);
        expect(aktuzla, isNotNull);
        expect(aktuzla!.countryName, 'Türkiye');
        expect(aktuzla.administrativeArea, isNotNull);
        expect(
          OfflineCityCatalog.distanceKm(
            39.329200,
            42.289504,
            aktuzla.latitude,
            aktuzla.longitude,
          ),
          lessThan(25.0),
        );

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
        final southAfrica = OfflineCityCatalog.findNearest(-27.9777, 26.7383);
        expect(southAfrica, isNull);
      },
    );

    test(
        'searches Turkish, English, and Arabic names without accent sensitivity',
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

    testWidgets(
      'supports two-step province -> district selection with back navigation and world cities',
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

        // Step 1 shows provinces without dumping individual districts flat.
        expect(find.text('Adana'), findsOneWidget);
        expect(find.text('Aladağ'), findsNothing);

        // Search Erzincan and drill into Step 2 (Province Center + Districts).
        await tester.enterText(
          find.byKey(const ValueKey('cityPickerSearchField')),
          'erzincan',
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey('cityPickerItem_tr_24_erzincan')),
        );
        await tester.pumpAndSettle();

        // Step 2 displays Province Center + Erzincan districts without duplicating Merkez.
        expect(
          find.byKey(
            const ValueKey('cityPickerProvinceCenter_tr_24_erzincan'),
          ),
          findsOneWidget,
        );
        expect(find.text('İl Merkezi'), findsOneWidget);
        expect(find.text('Çayırlı'), findsOneWidget);
        expect(find.text('Kemah'), findsOneWidget);
        expect(find.text('Merkez'), findsNothing);

        // Back button returns cleanly to Step 1 (81 provinces).
        await tester.tap(find.byKey(const ValueKey('cityPickerBackButton')));
        await tester.pumpAndSettle();
        expect(find.text('Adana'), findsOneWidget);
        expect(find.text('İl Merkezi'), findsNothing);

        // Drill back into Erzincan, filter Tercan inside Step 2, and select it.
        await tester.enterText(
          find.byKey(const ValueKey('cityPickerSearchField')),
          'erzincan',
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('cityPickerItem_tr_24_erzincan')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('cityPickerSearchField')),
          'tercan',
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('cityPickerItem_tr_24_tercan')),
        );
        await tester.pumpAndSettle();

        expect(selected?.id, 'tr_24_tercan');
        expect(selected?.name, 'Tercan');
        expect(selected?.administrativeArea, 'Erzincan');
      },
    );
  });

  group('Turkey 81-province / 973-district dataset integrity', () {
    test(
      'covers all 81 provinces, all 973 official districts, distinct coordinates, and 27 world cities',
      () {
        expect(OfflineCityCatalog.turkeyProvinces.length, 81);
        expect(OfflineCityCatalog.worldCities.length, 27);

        final plateCodes = OfflineCityCatalog.turkeyProvinces
            .map((p) => p.plateCode)
            .whereType<int>()
            .toSet();
        expect(plateCodes.length, 81);
        expect(plateCodes.contains(1), isTrue);
        expect(plateCodes.contains(81), isTrue);

        var officialTotal = 0;
        final districtCoordKeys = <String>{};

        for (final province in OfflineCityCatalog.turkeyProvinces) {
          expect(province.latitude, inInclusiveRange(35.5, 42.3));
          expect(province.longitude, inInclusiveRange(25.5, 45.0));

          final districts = OfflineCityCatalog.districtsForProvince(
            province.name,
          );
          expect(
            districts,
            isNotEmpty,
            reason: '${province.name} has no districts',
          );

          final namesInProvince = <String>{};
          for (final district in districts) {
            expect(
              district.name.toLowerCase(),
              isNot('merkez'),
              reason: 'Merkez must not duplicate Province Center',
            );
            expect(
              namesInProvince.add(district.name),
              isTrue,
              reason: 'Duplicate district ${district.name} in ${province.name}',
            );
            expect(district.latitude, inInclusiveRange(35.5, 42.3));
            expect(district.longitude, inInclusiveRange(25.5, 45.0));

            final coordKey = '${district.latitude.toStringAsFixed(4)},'
                '${district.longitude.toStringAsFixed(4)}';
            expect(
              districtCoordKeys.add(coordKey),
              isTrue,
              reason: 'Duplicate district coordinate at ${district.id}',
            );

            // District coordinates must stay within Turkey provincial reach.
            final distFromProv = OfflineCityCatalog.distanceKm(
              district.latitude,
              district.longitude,
              province.latitude,
              province.longitude,
            );
            expect(
              distFromProv,
              lessThan(180.0),
              reason: '${district.id} is unexpectedly far from province center',
            );
          }

          officialTotal +=
              districts.length + (province.hasMerkezDistrict ? 1 : 0);
        }

        expect(officialTotal, OfflineCityCatalog.officialDistrictCount);
        expect(officialTotal, 973);
      },
    );

    test('disambiguates same-named districts across different provinces', () {
      final ereglis = OfflineCityCatalog.turkeyDistricts
          .where((d) => d.name == 'Ereğli')
          .toList();
      expect(ereglis.length, 2);
      expect(
        ereglis.map((d) => d.administrativeArea).toSet(),
        {'Konya', 'Zonguldak'},
      );
      expect(ereglis[0].id, isNot(ereglis[1].id));

      final kales = OfflineCityCatalog.turkeyDistricts
          .where((d) => d.name == 'Kale')
          .toList();
      expect(kales.length, 2);
      expect(
        kales.map((d) => d.administrativeArea).toSet(),
        {'Denizli', 'Malatya'},
      );

      final yenisehirs = OfflineCityCatalog.turkeyDistricts
          .where((d) => d.name == 'Yenişehir')
          .toList();
      expect(yenisehirs.length, 3);
      expect(
        yenisehirs.map((d) => d.administrativeArea).toSet(),
        {'Bursa', 'Diyarbakır', 'Mersin'},
      );
    });

    test(
      'computes valid region-distinct prayer times for western, central, southern, and eastern districts',
      () {
        const diyanetMethod = CalculationMethodProfile(
          id: 'turkey_diyanet',
          name: 'Turkey (Diyanet)',
          fajrAngle: 18.0,
          ishaAngle: 17.0,
        );
        final dateUtc = DateTime.utc(2026, 6, 15);

        final enez = OfflineCityCatalog.turkeyDistricts
            .firstWhere((d) => d.id == 'tr_22_enez');
        final tercan = OfflineCityCatalog.turkeyDistricts
            .firstWhere((d) => d.id == 'tr_24_tercan');
        final alanya = OfflineCityCatalog.turkeyDistricts
            .firstWhere((d) => d.id == 'tr_07_alanya');
        final malazgirt = OfflineCityCatalog.turkeyDistricts
            .firstWhere((d) => d.id == 'tr_49_malazgirt');

        DateTime dhuhrFor(OfflineCityEntry entry) {
          final result = PrayerCalculator(
            PrayerCalculationConfig(
              latitude: entry.latitude,
              longitude: entry.longitude,
              dateUtc: dateUtc,
              method: diyanetMethod,
              asrConvention: AsrConvention.singleShadow,
            ),
          ).calculate();
          expect(result, isA<Success>());
          final times = (result as Success).value;
          expect(times.fajr.isBefore(times.sunrise), isTrue);
          expect(times.sunrise.isBefore(times.dhuhr), isTrue);
          expect(times.dhuhr.isBefore(times.asr), isTrue);
          expect(times.asr.isBefore(times.maghrib), isTrue);
          expect(times.maghrib.isBefore(times.isha), isTrue);
          return times.dhuhr;
        }

        final malazgirtDhuhr = dhuhrFor(malazgirt);
        final tercanDhuhr = dhuhrFor(tercan);
        final alanyaDhuhr = dhuhrFor(alanya);
        final enezDhuhr = dhuhrFor(enez);

        // Easternmost Malazgirt reaches solar noon earlier than Tercan, Alanya,
        // and westernmost Enez.
        expect(malazgirtDhuhr.isBefore(tercanDhuhr), isTrue);
        expect(tercanDhuhr.isBefore(alanyaDhuhr), isTrue);
        expect(alanyaDhuhr.isBefore(enezDhuhr), isTrue);
      },
    );
  });
}
