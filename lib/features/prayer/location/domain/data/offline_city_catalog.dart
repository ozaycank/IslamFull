import 'dart:math' as math;

import '../../../../quran/domain/services/quran_search_service.dart';
import 'turkey_locations_data.dart';

class OfflineCityEntry {
  final String id;
  final String name;
  final String? administrativeArea;
  final String countryName;
  final String? nameEn;
  final String? nameAr;
  final String? countryNameEn;
  final String? countryNameAr;
  final double latitude;
  final double longitude;
  final bool isTurkey;
  final double matchRadiusKm;
  final int? plateCode;
  final bool hasMerkezDistrict;

  const OfflineCityEntry({
    required this.id,
    required this.name,
    this.administrativeArea,
    required this.countryName,
    this.nameEn,
    this.nameAr,
    this.countryNameEn,
    this.countryNameAr,
    required this.latitude,
    required this.longitude,
    required this.isTurkey,
    this.matchRadiusKm = 45.0,
    this.plateCode,
    this.hasMerkezDistrict = false,
  });

  bool get isTurkeyProvince => isTurkey && administrativeArea == null;

  bool get isTurkeyDistrict => isTurkey && administrativeArea != null;

  String localizedName(String languageCode) {
    final code = languageCode.split('_').first.toLowerCase();
    return switch (code) {
      'ar' => nameAr ?? name,
      'en' => nameEn ?? name,
      _ => name,
    };
  }

  String localizedCountry(String languageCode) {
    final code = languageCode.split('_').first.toLowerCase();
    return switch (code) {
      'ar' => countryNameAr ?? countryName,
      'en' => countryNameEn ?? countryName,
      _ => countryName,
    };
  }

  String formattedSubtitle(String languageCode) {
    final country = localizedCountry(languageCode);
    final admin = administrativeArea?.trim();
    if (admin != null && admin.isNotEmpty) {
      return '$admin, $country';
    }
    return country;
  }
}

/// Offline catalog of all 81 provinces and all 973 official districts of
/// Türkiye (51 Merkez represented by their province center + 922 named
/// districts) alongside major world and Islamic cities.
///
/// Serves both the two-step searchable offline city/district picker and the
/// Web / offline reverse-geocoding fallback when native platform geocoders are
/// unavailable.
class OfflineCityCatalog {
  OfflineCityCatalog._();

  static const double _earthRadiusKm = 6371.0;

  static const int officialProvinceCount = officialTurkeyProvinceCount;
  static const int officialDistrictCount = officialTurkeyDistrictCount;

  static const List<OfflineCityEntry> turkeyProvinces = turkeyProvinceEntries;

  static const List<OfflineCityEntry> turkeyDistricts = turkeyDistrictEntries;

  static const List<OfflineCityEntry> worldCities = <OfflineCityEntry>[
    OfflineCityEntry(
      id: 'sa_makkah',
      name: 'Mekke',
      nameEn: 'Makkah',
      nameAr: 'مكة المكرمة',
      countryName: 'Suudi Arabistan',
      countryNameEn: 'Saudi Arabia',
      countryNameAr: 'المملكة العربية السعودية',
      latitude: 21.4225,
      longitude: 39.8262,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'sa_madinah',
      name: 'Medine',
      nameEn: 'Madinah',
      nameAr: 'المدينة المنورة',
      countryName: 'Suudi Arabistan',
      countryNameEn: 'Saudi Arabia',
      countryNameAr: 'المملكة العربية السعودية',
      latitude: 24.5247,
      longitude: 39.5692,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'ps_jerusalem',
      name: 'Kudüs',
      nameEn: 'Jerusalem',
      nameAr: 'القدس',
      countryName: 'Filistin',
      countryNameEn: 'Palestine',
      countryNameAr: 'فلسطين',
      latitude: 31.7767,
      longitude: 35.2345,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'eg_cairo',
      name: 'Kahire',
      nameEn: 'Cairo',
      nameAr: 'القاهرة',
      countryName: 'Mısır',
      countryNameEn: 'Egypt',
      countryNameAr: 'مصر',
      latitude: 30.0444,
      longitude: 31.2357,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'sa_riyadh',
      name: 'Riyad',
      nameEn: 'Riyadh',
      nameAr: 'الرياض',
      countryName: 'Suudi Arabistan',
      countryNameEn: 'Saudi Arabia',
      countryNameAr: 'المملكة العربية السعودية',
      latitude: 24.7136,
      longitude: 46.6753,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'sa_jeddah',
      name: 'Cidde',
      nameEn: 'Jeddah',
      nameAr: 'جدة',
      countryName: 'Suudi Arabistan',
      countryNameEn: 'Saudi Arabia',
      countryNameAr: 'المملكة العربية السعودية',
      latitude: 21.5433,
      longitude: 39.1728,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'qa_doha',
      name: 'Doha',
      nameEn: 'Doha',
      nameAr: 'الدوحة',
      countryName: 'Katar',
      countryNameEn: 'Qatar',
      countryNameAr: 'قطر',
      latitude: 25.2854,
      longitude: 51.5310,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'ae_dubai',
      name: 'Dubai',
      nameEn: 'Dubai',
      nameAr: 'دبي',
      countryName: 'BAE',
      countryNameEn: 'United Arab Emirates',
      countryNameAr: 'الإمارات العربية المتحدة',
      latitude: 25.2048,
      longitude: 55.2708,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'az_baku',
      name: 'Bakü',
      nameEn: 'Baku',
      nameAr: 'باكو',
      countryName: 'Azerbaycan',
      countryNameEn: 'Azerbaijan',
      countryNameAr: 'أذربيجان',
      latitude: 40.4093,
      longitude: 49.8671,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'cy_nicosia',
      name: 'Lefkoşa',
      nameEn: 'Nicosia',
      nameAr: 'نيقوسيا',
      countryName: 'KKTC',
      countryNameEn: 'Cyprus',
      countryNameAr: 'قبرص',
      latitude: 35.1856,
      longitude: 33.3823,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'ba_sarajevo',
      name: 'Saraybosna',
      nameEn: 'Sarajevo',
      nameAr: 'سراييفو',
      countryName: 'Bosna-Hersek',
      countryNameEn: 'Bosnia and Herzegovina',
      countryNameAr: 'البوسنة والهرسك',
      latitude: 43.8563,
      longitude: 18.4131,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'mk_skopje',
      name: 'Üsküp',
      nameEn: 'Skopje',
      nameAr: 'إسكوبيه',
      countryName: 'Kuzey Makedonya',
      countryNameEn: 'North Macedonia',
      countryNameAr: 'مقدونيا الشمالية',
      latitude: 41.9981,
      longitude: 21.4254,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'xk_pristina',
      name: 'Priştine',
      nameEn: 'Pristina',
      nameAr: 'بريشتينا',
      countryName: 'Kosova',
      countryNameEn: 'Kosovo',
      countryNameAr: 'كوسوفو',
      latitude: 42.6629,
      longitude: 21.1655,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'gb_london',
      name: 'Londra',
      nameEn: 'London',
      nameAr: 'لندن',
      countryName: 'Birleşik Krallık',
      countryNameEn: 'United Kingdom',
      countryNameAr: 'المملكة المتحدة',
      latitude: 51.5072,
      longitude: -0.1276,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'de_berlin',
      name: 'Berlin',
      nameEn: 'Berlin',
      nameAr: 'برلين',
      countryName: 'Almanya',
      countryNameEn: 'Germany',
      countryNameAr: 'ألمانيا',
      latitude: 52.5200,
      longitude: 13.4050,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'de_cologne',
      name: 'Köln',
      nameEn: 'Cologne',
      nameAr: 'كولونيا',
      countryName: 'Almanya',
      countryNameEn: 'Germany',
      countryNameAr: 'ألمانيا',
      latitude: 50.9375,
      longitude: 6.9603,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'de_munich',
      name: 'Münih',
      nameEn: 'Munich',
      nameAr: 'ميونخ',
      countryName: 'Almanya',
      countryNameEn: 'Germany',
      countryNameAr: 'ألمانيا',
      latitude: 48.1351,
      longitude: 11.5820,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'de_frankfurt',
      name: 'Frankfurt',
      nameEn: 'Frankfurt',
      nameAr: 'فرانكفورت',
      countryName: 'Almanya',
      countryNameEn: 'Germany',
      countryNameAr: 'ألمانيا',
      latitude: 50.1109,
      longitude: 8.6821,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'fr_paris',
      name: 'Paris',
      nameEn: 'Paris',
      nameAr: 'باريس',
      countryName: 'Fransa',
      countryNameEn: 'France',
      countryNameAr: 'فرنسا',
      latitude: 48.8566,
      longitude: 2.3522,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'nl_amsterdam',
      name: 'Amsterdam',
      nameEn: 'Amsterdam',
      nameAr: 'أمستردام',
      countryName: 'Hollanda',
      countryNameEn: 'Netherlands',
      countryNameAr: 'هولندا',
      latitude: 52.3676,
      longitude: 4.9041,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'be_brussels',
      name: 'Brüksel',
      nameEn: 'Brussels',
      nameAr: 'بروكسل',
      countryName: 'Belçika',
      countryNameEn: 'Belgium',
      countryNameAr: 'بلجيكا',
      latitude: 50.8503,
      longitude: 4.3517,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'at_vienna',
      name: 'Viyana',
      nameEn: 'Vienna',
      nameAr: 'فيينا',
      countryName: 'Avusturya',
      countryNameEn: 'Austria',
      countryNameAr: 'النمسا',
      latitude: 48.2082,
      longitude: 16.3738,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'ch_zurich',
      name: 'Zürih',
      nameEn: 'Zurich',
      nameAr: 'زيورخ',
      countryName: 'İsviçre',
      countryNameEn: 'Switzerland',
      countryNameAr: 'سويسرا',
      latitude: 47.3769,
      longitude: 8.5417,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'us_new_york',
      name: 'New York',
      nameEn: 'New York',
      nameAr: 'نيويورك',
      countryName: 'ABD',
      countryNameEn: 'United States',
      countryNameAr: 'الولايات المتحدة',
      latitude: 40.7128,
      longitude: -74.0060,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'ca_toronto',
      name: 'Toronto',
      nameEn: 'Toronto',
      nameAr: 'تورنتو',
      countryName: 'Kanada',
      countryNameEn: 'Canada',
      countryNameAr: 'كندا',
      latitude: 43.6532,
      longitude: -79.3832,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'my_kuala_lumpur',
      name: 'Kuala Lumpur',
      nameEn: 'Kuala Lumpur',
      nameAr: 'كوالالمبور',
      countryName: 'Malezya',
      countryNameEn: 'Malaysia',
      countryNameAr: 'ماليزيا',
      latitude: 3.1390,
      longitude: 101.6869,
      isTurkey: false,
    ),
    OfflineCityEntry(
      id: 'id_jakarta',
      name: 'Cakarta',
      nameEn: 'Jakarta',
      nameAr: 'جاكرتا',
      countryName: 'Endonezya',
      countryNameEn: 'Indonesia',
      countryNameAr: 'إندونيسيا',
      latitude: -6.2088,
      longitude: 106.8456,
      isTurkey: false,
    ),
  ];

  static final List<OfflineCityEntry> entries =
      List<OfflineCityEntry>.unmodifiable(
    <OfflineCityEntry>[
      ...turkeyProvinceEntries,
      ...turkeyDistrictEntries,
      ...worldCities,
    ],
  );

  static final Map<String, List<OfflineCityEntry>> _districtsByProvince =
      _buildDistrictIndex();

  static Map<String, List<OfflineCityEntry>> _buildDistrictIndex() {
    final grouped = <String, List<OfflineCityEntry>>{};
    for (final district in turkeyDistrictEntries) {
      final province = district.administrativeArea;
      if (province == null) {
        continue;
      }
      grouped.putIfAbsent(province, () => <OfflineCityEntry>[]).add(district);
    }
    return <String, List<OfflineCityEntry>>{
      for (final entry in grouped.entries)
        entry.key: List<OfflineCityEntry>.unmodifiable(entry.value),
    };
  }

  /// Returns all non-Merkez districts belonging to [provinceName] in Turkish
  /// alphabetical order.
  static List<OfflineCityEntry> districtsForProvince(String provinceName) {
    return _districtsByProvince[provinceName] ?? const <OfflineCityEntry>[];
  }

  static double distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degreesToRadians(lat1)) *
            math.cos(_degreesToRadians(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return _earthRadiusKm * c;
  }

  static double _degreesToRadians(double degrees) => degrees * math.pi / 180.0;

  /// Returns the closest verified city or district within its conservative
  /// geographic radius, or `null` if coordinates are outside all covered areas.
  static OfflineCityEntry? findNearest(double latitude, double longitude) {
    if (!latitude.isFinite || !longitude.isFinite) {
      return null;
    }

    OfflineCityEntry? best;
    var bestDistance = double.infinity;

    for (final entry in entries) {
      final distance = distanceKm(
        latitude,
        longitude,
        entry.latitude,
        entry.longitude,
      );
      if (distance <= entry.matchRadiusKm && distance < bestDistance) {
        best = entry;
        bestDistance = distance;
      }
    }

    return best;
  }

  /// Accent- and script-insensitive search across Turkish, English, and Arabic
  /// names within [source] (defaults to the full catalog).
  static List<OfflineCityEntry> search(
    String query, {
    List<OfflineCityEntry>? source,
  }) {
    final pool = source ?? entries;
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return pool;
    }

    if (QuranSearchService.containsArabicScript(trimmed)) {
      final normalized = QuranSearchService.normalizeArabic(trimmed);
      if (normalized.isEmpty) {
        return pool;
      }
      return pool.where((entry) {
        final nameAr = entry.nameAr;
        final countryAr = entry.countryNameAr;
        return (nameAr != null &&
                QuranSearchService.normalizeArabic(nameAr)
                    .contains(normalized)) ||
            (countryAr != null &&
                QuranSearchService.normalizeArabic(countryAr)
                    .contains(normalized));
      }).toList(growable: false);
    }

    final normalized = QuranSearchService.normalizeLatin(trimmed);
    if (normalized.isEmpty) {
      return pool;
    }

    return pool.where((entry) {
      return QuranSearchService.normalizeLatin(entry.name)
              .contains(normalized) ||
          (entry.administrativeArea != null &&
              QuranSearchService.normalizeLatin(entry.administrativeArea!)
                  .contains(normalized)) ||
          (entry.nameEn != null &&
              QuranSearchService.normalizeLatin(entry.nameEn!)
                  .contains(normalized)) ||
          QuranSearchService.normalizeLatin(entry.countryName)
              .contains(normalized) ||
          (entry.countryNameEn != null &&
              QuranSearchService.normalizeLatin(entry.countryNameEn!)
                  .contains(normalized));
    }).toList(growable: false);
  }
}
