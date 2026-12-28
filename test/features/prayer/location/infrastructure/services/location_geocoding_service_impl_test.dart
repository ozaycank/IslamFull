import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding/geocoding.dart';
import 'package:mocktail/mocktail.dart';

import 'package:islamfull/core/base/result.dart';
import 'package:islamfull/features/prayer/location/domain/interfaces/location_geocoding_service.dart';
import 'package:islamfull/features/prayer/location/domain/interfaces/location_service.dart';
import 'package:islamfull/features/prayer/location/infrastructure/datasources/geocoding_data_source.dart';
import 'package:islamfull/features/prayer/location/infrastructure/services/location_geocoding_service_impl.dart';

class MockGeocodingDataSource extends Mock implements GeocodingDataSource {}

void main() {
  late MockGeocodingDataSource dataSource;
  late LocationGeocodingServiceImpl service;

  setUp(() {
    dataSource = MockGeocodingDataSource();

    service = LocationGeocodingServiceImpl(
      dataSource,
    );
  });

  test(
    'returns city and country from platform geocoding without inventing province',
    () async {
      when(
        () => dataSource.getPlacemarks(
          41.0082,
          28.9784,
        ),
      ).thenAnswer(
        (_) async => [
          const Placemark(
            locality: 'Istanbul',
            country: 'Türkiye',
          ),
        ],
      );

      final result = await service.reverseGeocode(
        41.0082,
        28.9784,
      );

      expect(
        result,
        isA<Success<GeocodedLocation, LocationFailure>>(),
      );

      final value =
          (result as Success<GeocodedLocation, LocationFailure>).value;

      expect(
        value.city,
        'Istanbul',
      );

      expect(
        value.administrativeArea,
        isNull,
      );

      expect(
        value.country,
        'Türkiye',
      );
    },
  );

  test(
    'returns failure when platform geocoding returns no placemarks',
    () async {
      when(
        () => dataSource.getPlacemarks(
          39.9334,
          32.8597,
        ),
      ).thenAnswer(
        (_) async => [],
      );

      final result = await service.reverseGeocode(
        39.9334,
        32.8597,
      );

      expect(
        result,
        isA<ResultFailure<GeocodedLocation, LocationFailure>>(),
      );

      final failure =
          (result as ResultFailure<GeocodedLocation, LocationFailure>).failure;

      expect(
        failure.code,
        'locationGeocodingFailed',
      );
    },
  );

  test(
    'returns failure when platform geocoding throws',
    () async {
      when(
        () => dataSource.getPlacemarks(
          51.5074,
          -0.1278,
        ),
      ).thenThrow(
        Exception(
          'Platform geocoder unavailable',
        ),
      );

      final result = await service.reverseGeocode(
        51.5074,
        -0.1278,
      );

      expect(
        result,
        isA<ResultFailure<GeocodedLocation, LocationFailure>>(),
      );

      final failure =
          (result as ResultFailure<GeocodedLocation, LocationFailure>).failure;

      expect(
        failure.code,
        'locationGeocodingFailed',
      );
    },
  );

  test(
    'returns failure when platform placemark contains no usable place name',
    () async {
      when(
        () => dataSource.getPlacemarks(
          0,
          0,
        ),
      ).thenAnswer(
        (_) async => [
          const Placemark(),
        ],
      );

      final result = await service.reverseGeocode(
        0,
        0,
      );

      expect(
        result,
        isA<ResultFailure<GeocodedLocation, LocationFailure>>(),
      );
    },
  );
  test(
    'finds Malazgirt district and Muş province in a later placemark after a country-only result',
    () async {
      when(() => dataSource.getPlacemarks(39.15, 42.54)).thenAnswer(
        (_) async => [
          const Placemark(country: 'Türkiye'),
          const Placemark(
            locality: 'Aktuzla',
            subAdministrativeArea: 'Malazgirt',
            administrativeArea: 'Muş',
            country: 'Türkiye',
          ),
        ],
      );

      final result = await service.reverseGeocode(39.15, 42.54);
      expect(result, isA<Success<GeocodedLocation, LocationFailure>>());
      final names =
          (result as Success<GeocodedLocation, LocationFailure>).value;
      expect(names.city, 'Malazgirt');
      expect(names.administrativeArea, 'Muş');
      expect(names.country, 'Türkiye');
    },
  );

  test(
    'country-only geocoding is not misrepresented as a city',
    () async {
      when(() => dataSource.getPlacemarks(39.0, 42.0)).thenAnswer(
        (_) async => [const Placemark(country: 'Türkiye')],
      );

      final result = await service.reverseGeocode(39.0, 42.0);
      expect(result, isA<Success<GeocodedLocation, LocationFailure>>());
      final names =
          (result as Success<GeocodedLocation, LocationFailure>).value;
      expect(names.city, isEmpty);
      expect(names.administrativeArea, isNull);
      expect(names.country, 'Türkiye');
    },
  );

  test(
    'skips Merkez district placeholder and retains province name',
    () async {
      when(() => dataSource.getPlacemarks(38.7432, 41.5064)).thenAnswer(
        (_) async => [
          const Placemark(
            subAdministrativeArea: 'Merkez',
            locality: 'Muş',
            administrativeArea: 'Muş',
            country: 'Türkiye',
          ),
        ],
      );

      final result = await service.reverseGeocode(38.7432, 41.5064);
      expect(result, isA<Success<GeocodedLocation, LocationFailure>>());
      final names =
          (result as Success<GeocodedLocation, LocationFailure>).value;
      expect(names.city, 'Muş');
      expect(names.administrativeArea, 'Muş');
      expect(names.country, 'Türkiye');
    },
  );
}
