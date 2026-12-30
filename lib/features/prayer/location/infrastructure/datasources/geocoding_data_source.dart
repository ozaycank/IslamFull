import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geocoding/geocoding.dart' as geo;
import 'package:injectable/injectable.dart';

import '../../domain/data/offline_city_catalog.dart';

@lazySingleton
class GeocodingDataSource {
  Future<List<geo.Placemark>> getPlacemarks(double lat, double lng) async {
    // package:geocoding has no Web implementation and throws
    // MissingPluginException on Chrome/Web. Use the bundled offline city
    // gazetteer directly on Web, and as a fallback when native geocoding is
    // unavailable (e.g., offline mobile devices).
    if (kIsWeb) {
      return _offlineFallbackPlacemarks(lat, lng);
    }

    try {
      final nativePlacemarks = await geo.placemarkFromCoordinates(lat, lng);
      if (nativePlacemarks.isNotEmpty) {
        return nativePlacemarks;
      }
    } catch (_) {
      // Fall through to offline gazetteer lookup.
    }

    return _offlineFallbackPlacemarks(lat, lng);
  }

  List<geo.Placemark> _offlineFallbackPlacemarks(double lat, double lng) {
    final match = OfflineCityCatalog.findNearest(lat, lng);
    if (match == null) {
      return const <geo.Placemark>[];
    }

    if (match.administrativeArea != null &&
        match.administrativeArea!.trim().isNotEmpty) {
      return <geo.Placemark>[
        geo.Placemark(
          subAdministrativeArea: match.name,
          administrativeArea: match.administrativeArea,
          country: match.countryName,
        ),
      ];
    }

    return <geo.Placemark>[
      geo.Placemark(
        locality: match.name,
        country: match.countryName,
      ),
    ];
  }
}
