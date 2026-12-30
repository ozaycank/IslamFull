import 'dart:math' as math;

import '../../../../quran/domain/services/quran_search_service.dart';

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
  });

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

/// Offline catalog of all 81 provinces of Türkiye, notable districts (including
/// Muş districts such as Malazgirt), and major world/Islamic cities.
///
/// Serves both the searchable offline city picker and the Web / offline
/// reverse-geocoding fallback when native platform geocoders are unavailable.
class OfflineCityCatalog {
  OfflineCityCatalog._();

  static const double _earthRadiusKm = 6371.0;

  static const List<OfflineCityEntry> entries = <OfflineCityEntry>[
    // ── Türkiye: All 81 Provinces (01–81) ──────────────────────────────────
    OfflineCityEntry(id: 'tr_01_adana', name: 'Adana', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.0000, longitude: 35.3213, isTurkey: true),
    OfflineCityEntry(id: 'tr_02_adiyaman', name: 'Adıyaman', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.7648, longitude: 38.2786, isTurkey: true),
    OfflineCityEntry(id: 'tr_03_afyon', name: 'Afyonkarahisar', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.7507, longitude: 30.5567, isTurkey: true),
    OfflineCityEntry(id: 'tr_04_agri', name: 'Ağrı', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.7191, longitude: 43.0503, isTurkey: true),
    OfflineCityEntry(id: 'tr_05_amasya', name: 'Amasya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.6499, longitude: 35.8353, isTurkey: true),
    OfflineCityEntry(id: 'tr_06_ankara', name: 'Ankara', nameAr: 'أنقرة', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.9334, longitude: 32.8597, isTurkey: true),
    OfflineCityEntry(id: 'tr_07_antalya', name: 'Antalya', nameAr: 'أنطاليا', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.8969, longitude: 30.7133, isTurkey: true),
    OfflineCityEntry(id: 'tr_08_artvin', name: 'Artvin', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.1828, longitude: 41.8183, isTurkey: true),
    OfflineCityEntry(id: 'tr_09_aydin', name: 'Aydın', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.8560, longitude: 27.8416, isTurkey: true),
    OfflineCityEntry(id: 'tr_10_balikesir', name: 'Balıkesir', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.6484, longitude: 27.8826, isTurkey: true),
    OfflineCityEntry(id: 'tr_11_bilecik', name: 'Bilecik', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.1451, longitude: 29.9799, isTurkey: true),
    OfflineCityEntry(id: 'tr_12_bingol', name: 'Bingöl', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.8855, longitude: 40.4983, isTurkey: true),
    OfflineCityEntry(id: 'tr_13_bitlis', name: 'Bitlis', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.4006, longitude: 42.1095, isTurkey: true),
    OfflineCityEntry(id: 'tr_14_bolu', name: 'Bolu', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.7350, longitude: 31.6061, isTurkey: true),
    OfflineCityEntry(id: 'tr_15_burdur', name: 'Burdur', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.7203, longitude: 30.2908, isTurkey: true),
    OfflineCityEntry(id: 'tr_16_bursa', name: 'Bursa', nameAr: 'بورصة', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.1885, longitude: 29.0610, isTurkey: true),
    OfflineCityEntry(id: 'tr_17_canakkale', name: 'Çanakkale', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.1553, longitude: 26.4142, isTurkey: true),
    OfflineCityEntry(id: 'tr_18_cankiri', name: 'Çankırı', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.6013, longitude: 33.6134, isTurkey: true),
    OfflineCityEntry(id: 'tr_19_corum', name: 'Çorum', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.5506, longitude: 34.9556, isTurkey: true),
    OfflineCityEntry(id: 'tr_20_denizli', name: 'Denizli', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.7765, longitude: 29.0864, isTurkey: true),
    OfflineCityEntry(id: 'tr_21_diyarbakir', name: 'Diyarbakır', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.9144, longitude: 40.2306, isTurkey: true),
    OfflineCityEntry(id: 'tr_22_edirne', name: 'Edirne', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.6771, longitude: 26.5557, isTurkey: true),
    OfflineCityEntry(id: 'tr_23_elazig', name: 'Elazığ', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.6810, longitude: 39.2264, isTurkey: true),
    OfflineCityEntry(id: 'tr_24_erzincan', name: 'Erzincan', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.7500, longitude: 39.5000, isTurkey: true),
    OfflineCityEntry(id: 'tr_25_erzurum', name: 'Erzurum', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.9043, longitude: 41.2679, isTurkey: true),
    OfflineCityEntry(id: 'tr_26_eskisehir', name: 'Eskişehir', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.7767, longitude: 30.5206, isTurkey: true),
    OfflineCityEntry(id: 'tr_27_gaziantep', name: 'Gaziantep', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.0662, longitude: 37.3833, isTurkey: true),
    OfflineCityEntry(id: 'tr_28_giresun', name: 'Giresun', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.9128, longitude: 38.3895, isTurkey: true),
    OfflineCityEntry(id: 'tr_29_gumushane', name: 'Gümüşhane', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.4603, longitude: 39.4814, isTurkey: true),
    OfflineCityEntry(id: 'tr_30_hakkari', name: 'Hakkâri', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.5833, longitude: 43.7333, isTurkey: true),
    OfflineCityEntry(id: 'tr_31_hatay', name: 'Hatay', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.2023, longitude: 36.1613, isTurkey: true),
    OfflineCityEntry(id: 'tr_32_isparta', name: 'Isparta', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.7648, longitude: 30.5566, isTurkey: true),
    OfflineCityEntry(id: 'tr_33_mersin', name: 'Mersin', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.8121, longitude: 34.6415, isTurkey: true),
    OfflineCityEntry(id: 'tr_34_istanbul', name: 'İstanbul', nameEn: 'Istanbul', nameAr: 'إسطنبول', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.0082, longitude: 28.9784, isTurkey: true),
    OfflineCityEntry(id: 'tr_35_izmir', name: 'İzmir', nameEn: 'Izmir', nameAr: 'إزمير', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.4237, longitude: 27.1428, isTurkey: true),
    OfflineCityEntry(id: 'tr_36_kars', name: 'Kars', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.6013, longitude: 43.0975, isTurkey: true),
    OfflineCityEntry(id: 'tr_37_kastamonu', name: 'Kastamonu', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.3887, longitude: 33.7827, isTurkey: true),
    OfflineCityEntry(id: 'tr_38_kayseri', name: 'Kayseri', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.7312, longitude: 35.4787, isTurkey: true),
    OfflineCityEntry(id: 'tr_39_kirklareli', name: 'Kırklareli', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.7333, longitude: 27.2167, isTurkey: true),
    OfflineCityEntry(id: 'tr_40_kirsehir', name: 'Kırşehir', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.1425, longitude: 34.1709, isTurkey: true),
    OfflineCityEntry(id: 'tr_41_kocaeli', name: 'Kocaeli', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.7654, longitude: 29.9408, isTurkey: true),
    OfflineCityEntry(id: 'tr_42_konya', name: 'Konya', nameAr: 'قونية', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.8746, longitude: 32.4932, isTurkey: true),
    OfflineCityEntry(id: 'tr_43_kutahya', name: 'Kütahya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.4167, longitude: 29.9833, isTurkey: true),
    OfflineCityEntry(id: 'tr_44_malatya', name: 'Malatya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.3552, longitude: 38.3095, isTurkey: true),
    OfflineCityEntry(id: 'tr_45_manisa', name: 'Manisa', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.6191, longitude: 27.4289, isTurkey: true),
    OfflineCityEntry(id: 'tr_46_kahramanmaras', name: 'Kahramanmaraş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.5858, longitude: 36.9371, isTurkey: true),
    OfflineCityEntry(id: 'tr_47_mardin', name: 'Mardin', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.3212, longitude: 40.7245, isTurkey: true),
    OfflineCityEntry(id: 'tr_48_mugla', name: 'Muğla', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.2153, longitude: 28.3636, isTurkey: true),
    OfflineCityEntry(id: 'tr_49_mus', name: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.7432, longitude: 41.5064, isTurkey: true),
    OfflineCityEntry(id: 'tr_50_nevsehir', name: 'Nevşehir', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.6244, longitude: 34.7239, isTurkey: true),
    OfflineCityEntry(id: 'tr_51_nigde', name: 'Niğde', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.9667, longitude: 34.6833, isTurkey: true),
    OfflineCityEntry(id: 'tr_52_ordu', name: 'Ordu', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.9839, longitude: 37.8764, isTurkey: true),
    OfflineCityEntry(id: 'tr_53_rize', name: 'Rize', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.0201, longitude: 40.5234, isTurkey: true),
    OfflineCityEntry(id: 'tr_54_sakarya', name: 'Sakarya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.7569, longitude: 30.3783, isTurkey: true),
    OfflineCityEntry(id: 'tr_55_samsun', name: 'Samsun', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.2867, longitude: 36.3300, isTurkey: true),
    OfflineCityEntry(id: 'tr_56_siirt', name: 'Siirt', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.9333, longitude: 41.9500, isTurkey: true),
    OfflineCityEntry(id: 'tr_57_sinop', name: 'Sinop', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 42.0231, longitude: 35.1531, isTurkey: true),
    OfflineCityEntry(id: 'tr_58_sivas', name: 'Sivas', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.7477, longitude: 37.0179, isTurkey: true),
    OfflineCityEntry(id: 'tr_59_tekirdag', name: 'Tekirdağ', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.9780, longitude: 27.5110, isTurkey: true),
    OfflineCityEntry(id: 'tr_60_tokat', name: 'Tokat', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.3167, longitude: 36.5500, isTurkey: true),
    OfflineCityEntry(id: 'tr_61_trabzon', name: 'Trabzon', nameAr: 'طرابزون', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.0027, longitude: 39.7168, isTurkey: true),
    OfflineCityEntry(id: 'tr_62_tunceli', name: 'Tunceli', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.1079, longitude: 39.5401, isTurkey: true),
    OfflineCityEntry(id: 'tr_63_sanliurfa', name: 'Şanlıurfa', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.1674, longitude: 38.7955, isTurkey: true),
    OfflineCityEntry(id: 'tr_64_usak', name: 'Uşak', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.6823, longitude: 29.4082, isTurkey: true),
    OfflineCityEntry(id: 'tr_65_van', name: 'Van', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.4942, longitude: 43.3800, isTurkey: true),
    OfflineCityEntry(id: 'tr_66_yozgat', name: 'Yozgat', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.8181, longitude: 34.8147, isTurkey: true),
    OfflineCityEntry(id: 'tr_67_zonguldak', name: 'Zonguldak', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.4564, longitude: 31.7987, isTurkey: true),
    OfflineCityEntry(id: 'tr_68_aksaray', name: 'Aksaray', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.3687, longitude: 34.0370, isTurkey: true),
    OfflineCityEntry(id: 'tr_69_bayburt', name: 'Bayburt', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.2552, longitude: 40.2249, isTurkey: true),
    OfflineCityEntry(id: 'tr_70_karaman', name: 'Karaman', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.1759, longitude: 33.2287, isTurkey: true),
    OfflineCityEntry(id: 'tr_71_kirikkale', name: 'Kırıkkale', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.8468, longitude: 33.5153, isTurkey: true),
    OfflineCityEntry(id: 'tr_72_batman', name: 'Batman', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.8812, longitude: 41.1351, isTurkey: true),
    OfflineCityEntry(id: 'tr_73_sirnak', name: 'Şırnak', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.5164, longitude: 42.4611, isTurkey: true),
    OfflineCityEntry(id: 'tr_74_bartin', name: 'Bartın', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.6344, longitude: 32.3375, isTurkey: true),
    OfflineCityEntry(id: 'tr_75_ardahan', name: 'Ardahan', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.1105, longitude: 42.7022, isTurkey: true),
    OfflineCityEntry(id: 'tr_76_igdir', name: 'Iğdır', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.9167, longitude: 44.0333, isTurkey: true),
    OfflineCityEntry(id: 'tr_77_yalova', name: 'Yalova', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.6500, longitude: 29.2667, isTurkey: true),
    OfflineCityEntry(id: 'tr_78_karabuk', name: 'Karabük', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.2061, longitude: 32.6204, isTurkey: true),
    OfflineCityEntry(id: 'tr_79_kilis', name: 'Kilis', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.7184, longitude: 37.1212, isTurkey: true),
    OfflineCityEntry(id: 'tr_80_osmaniye', name: 'Osmaniye', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.0742, longitude: 36.2478, isTurkey: true),
    OfflineCityEntry(id: 'tr_81_duzce', name: 'Düzce', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.8438, longitude: 31.1565, isTurkey: true),

    // ── Türkiye: Notable Districts (incl. all Muş districts & regional hubs) ─
    OfflineCityEntry(id: 'tr_49_malazgirt', name: 'Malazgirt', administrativeArea: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.1469, longitude: 42.5336, isTurkey: true, matchRadiusKm: 35.0),
    OfflineCityEntry(id: 'tr_49_bulanik', name: 'Bulanık', administrativeArea: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.0933, longitude: 42.2711, isTurkey: true, matchRadiusKm: 35.0),
    OfflineCityEntry(id: 'tr_49_varto', name: 'Varto', administrativeArea: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.1708, longitude: 41.4547, isTurkey: true, matchRadiusKm: 30.0),
    OfflineCityEntry(id: 'tr_49_haskoy', name: 'Hasköy', administrativeArea: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.6856, longitude: 41.6828, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_49_korkut', name: 'Korkut', administrativeArea: 'Muş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.7381, longitude: 41.7847, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_41_gebze', name: 'Gebze', administrativeArea: 'Kocaeli', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.8028, longitude: 29.4307, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_07_alanya', name: 'Alanya', administrativeArea: 'Antalya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.5444, longitude: 31.9954, isTurkey: true, matchRadiusKm: 30.0),
    OfflineCityEntry(id: 'tr_48_bodrum', name: 'Bodrum', administrativeArea: 'Muğla', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.0344, longitude: 27.4305, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_48_fethiye', name: 'Fethiye', administrativeArea: 'Muğla', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.6213, longitude: 29.1164, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_31_iskenderun', name: 'İskenderun', administrativeArea: 'Hatay', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.5872, longitude: 36.1735, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_33_tarsus', name: 'Tarsus', administrativeArea: 'Mersin', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 36.9166, longitude: 34.8952, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_59_corlu', name: 'Çorlu', administrativeArea: 'Tekirdağ', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 41.1592, longitude: 27.8000, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_16_inegol', name: 'İnegöl', administrativeArea: 'Bursa', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.0781, longitude: 29.5133, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_10_bandirma', name: 'Bandırma', administrativeArea: 'Balıkesir', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 40.3522, longitude: 27.9767, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_09_nazilli', name: 'Nazilli', administrativeArea: 'Aydın', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.9125, longitude: 28.3206, isTurkey: true, matchRadiusKm: 20.0),
    OfflineCityEntry(id: 'tr_42_eregli', name: 'Ereğli', administrativeArea: 'Konya', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.5133, longitude: 34.0467, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_06_polatli', name: 'Polatlı', administrativeArea: 'Ankara', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.5842, longitude: 32.1472, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_46_elbistan', name: 'Elbistan', administrativeArea: 'Kahramanmaraş', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.2059, longitude: 37.1983, isTurkey: true, matchRadiusKm: 30.0),
    OfflineCityEntry(id: 'tr_73_cizre', name: 'Cizre', administrativeArea: 'Şırnak', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.3306, longitude: 42.1856, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_47_nusaybin', name: 'Nusaybin', administrativeArea: 'Mardin', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 37.0750, longitude: 41.2153, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_04_dogubayazit', name: 'Doğubayazıt', administrativeArea: 'Ağrı', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.5469, longitude: 44.0842, isTurkey: true, matchRadiusKm: 30.0),
    OfflineCityEntry(id: 'tr_65_ercis', name: 'Erciş', administrativeArea: 'Van', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 39.0289, longitude: 43.3600, isTurkey: true, matchRadiusKm: 30.0),
    OfflineCityEntry(id: 'tr_13_tatvan', name: 'Tatvan', administrativeArea: 'Bitlis', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.4922, longitude: 42.2814, isTurkey: true, matchRadiusKm: 25.0),
    OfflineCityEntry(id: 'tr_13_ahlat', name: 'Ahlat', administrativeArea: 'Bitlis', countryName: 'Türkiye', countryNameAr: 'تركيا', latitude: 38.7525, longitude: 42.4939, isTurkey: true, matchRadiusKm: 25.0),

    // ── Major World & Islamic Cities ───────────────────────────────────────
    OfflineCityEntry(id: 'sa_makkah', name: 'Mekke', nameEn: 'Makkah', nameAr: 'مكة المكرمة', countryName: 'Suudi Arabistan', countryNameEn: 'Saudi Arabia', countryNameAr: 'المملكة العربية السعودية', latitude: 21.4225, longitude: 39.8262, isTurkey: false),
    OfflineCityEntry(id: 'sa_madinah', name: 'Medine', nameEn: 'Madinah', nameAr: 'المدينة المنورة', countryName: 'Suudi Arabistan', countryNameEn: 'Saudi Arabia', countryNameAr: 'المملكة العربية السعودية', latitude: 24.5247, longitude: 39.5692, isTurkey: false),
    OfflineCityEntry(id: 'ps_jerusalem', name: 'Kudüs', nameEn: 'Jerusalem', nameAr: 'القدس', countryName: 'Filistin', countryNameEn: 'Palestine', countryNameAr: 'فلسطين', latitude: 31.7767, longitude: 35.2345, isTurkey: false),
    OfflineCityEntry(id: 'eg_cairo', name: 'Kahire', nameEn: 'Cairo', nameAr: 'القاهرة', countryName: 'Mısır', countryNameEn: 'Egypt', countryNameAr: 'مصر', latitude: 30.0444, longitude: 31.2357, isTurkey: false),
    OfflineCityEntry(id: 'sa_riyadh', name: 'Riyad', nameEn: 'Riyadh', nameAr: 'الرياض', countryName: 'Suudi Arabistan', countryNameEn: 'Saudi Arabia', countryNameAr: 'المملكة العربية السعودية', latitude: 24.7136, longitude: 46.6753, isTurkey: false),
    OfflineCityEntry(id: 'sa_jeddah', name: 'Cidde', nameEn: 'Jeddah', nameAr: 'جدة', countryName: 'Suudi Arabistan', countryNameEn: 'Saudi Arabia', countryNameAr: 'المملكة العربية السعودية', latitude: 21.5433, longitude: 39.1728, isTurkey: false),
    OfflineCityEntry(id: 'qa_doha', name: 'Doha', nameEn: 'Doha', nameAr: 'الدوحة', countryName: 'Katar', countryNameEn: 'Qatar', countryNameAr: 'قطر', latitude: 25.2854, longitude: 51.5310, isTurkey: false),
    OfflineCityEntry(id: 'ae_dubai', name: 'Dubai', nameEn: 'Dubai', nameAr: 'دبي', countryName: 'BAE', countryNameEn: 'United Arab Emirates', countryNameAr: 'الإمارات العربية المتحدة', latitude: 25.2048, longitude: 55.2708, isTurkey: false),
    OfflineCityEntry(id: 'az_baku', name: 'Bakü', nameEn: 'Baku', nameAr: 'باكو', countryName: 'Azerbaycan', countryNameEn: 'Azerbaijan', countryNameAr: 'أذربيجان', latitude: 40.4093, longitude: 49.8671, isTurkey: false),
    OfflineCityEntry(id: 'cy_nicosia', name: 'Lefkoşa', nameEn: 'Nicosia', nameAr: 'نيقوسيا', countryName: 'KKTC', countryNameEn: 'Cyprus', countryNameAr: 'قبرص', latitude: 35.1856, longitude: 33.3823, isTurkey: false),
    OfflineCityEntry(id: 'ba_sarajevo', name: 'Saraybosna', nameEn: 'Sarajevo', nameAr: 'سراييفو', countryName: 'Bosna-Hersek', countryNameEn: 'Bosnia and Herzegovina', countryNameAr: 'البوسنة والهرسك', latitude: 43.8563, longitude: 18.4131, isTurkey: false),
    OfflineCityEntry(id: 'mk_skopje', name: 'Üsküp', nameEn: 'Skopje', nameAr: 'إسكوبيه', countryName: 'Kuzey Makedonya', countryNameEn: 'North Macedonia', countryNameAr: 'مقدونيا الشمالية', latitude: 41.9981, longitude: 21.4254, isTurkey: false),
    OfflineCityEntry(id: 'xk_pristina', name: 'Priştine', nameEn: 'Pristina', nameAr: 'بريشتينا', countryName: 'Kosova', countryNameEn: 'Kosovo', countryNameAr: 'كوسوفو', latitude: 42.6629, longitude: 21.1655, isTurkey: false),
    OfflineCityEntry(id: 'gb_london', name: 'Londra', nameEn: 'London', nameAr: 'لندن', countryName: 'Birleşik Krallık', countryNameEn: 'United Kingdom', countryNameAr: 'المملكة المتحدة', latitude: 51.5072, longitude: -0.1276, isTurkey: false),
    OfflineCityEntry(id: 'de_berlin', name: 'Berlin', nameEn: 'Berlin', nameAr: 'برلين', countryName: 'Almanya', countryNameEn: 'Germany', countryNameAr: 'ألمانيا', latitude: 52.5200, longitude: 13.4050, isTurkey: false),
    OfflineCityEntry(id: 'de_cologne', name: 'Köln', nameEn: 'Cologne', nameAr: 'كولونيا', countryName: 'Almanya', countryNameEn: 'Germany', countryNameAr: 'ألمانيا', latitude: 50.9375, longitude: 6.9603, isTurkey: false),
    OfflineCityEntry(id: 'de_munich', name: 'Münih', nameEn: 'Munich', nameAr: 'ميونخ', countryName: 'Almanya', countryNameEn: 'Germany', countryNameAr: 'ألمانيا', latitude: 48.1351, longitude: 11.5820, isTurkey: false),
    OfflineCityEntry(id: 'de_frankfurt', name: 'Frankfurt', nameEn: 'Frankfurt', nameAr: 'فرانكفورت', countryName: 'Almanya', countryNameEn: 'Germany', countryNameAr: 'ألمانيا', latitude: 50.1109, longitude: 8.6821, isTurkey: false),
    OfflineCityEntry(id: 'fr_paris', name: 'Paris', nameEn: 'Paris', nameAr: 'باريس', countryName: 'Fransa', countryNameEn: 'France', countryNameAr: 'فرنسا', latitude: 48.8566, longitude: 2.3522, isTurkey: false),
    OfflineCityEntry(id: 'nl_amsterdam', name: 'Amsterdam', nameEn: 'Amsterdam', nameAr: 'أمستردام', countryName: 'Hollanda', countryNameEn: 'Netherlands', countryNameAr: 'هولندا', latitude: 52.3676, longitude: 4.9041, isTurkey: false),
    OfflineCityEntry(id: 'be_brussels', name: 'Brüksel', nameEn: 'Brussels', nameAr: 'بروكسل', countryName: 'Belçika', countryNameEn: 'Belgium', countryNameAr: 'بلجيكا', latitude: 50.8503, longitude: 4.3517, isTurkey: false),
    OfflineCityEntry(id: 'at_vienna', name: 'Viyana', nameEn: 'Vienna', nameAr: 'فيينا', countryName: 'Avusturya', countryNameEn: 'Austria', countryNameAr: 'النمسا', latitude: 48.2082, longitude: 16.3738, isTurkey: false),
    OfflineCityEntry(id: 'ch_zurich', name: 'Zürih', nameEn: 'Zurich', nameAr: 'زيورخ', countryName: 'İsviçre', countryNameEn: 'Switzerland', countryNameAr: 'سويسرا', latitude: 47.3769, longitude: 8.5417, isTurkey: false),
    OfflineCityEntry(id: 'us_new_york', name: 'New York', nameEn: 'New York', nameAr: 'نيويورك', countryName: 'ABD', countryNameEn: 'United States', countryNameAr: 'الولايات المتحدة', latitude: 40.7128, longitude: -74.0060, isTurkey: false),
    OfflineCityEntry(id: 'ca_toronto', name: 'Toronto', nameEn: 'Toronto', nameAr: 'تورنتو', countryName: 'Kanada', countryNameEn: 'Canada', countryNameAr: 'كندا', latitude: 43.6532, longitude: -79.3832, isTurkey: false),
    OfflineCityEntry(id: 'my_kuala_lumpur', name: 'Kuala Lumpur', nameEn: 'Kuala Lumpur', nameAr: 'كوالالمبور', countryName: 'Malezya', countryNameEn: 'Malaysia', countryNameAr: 'ماليزيا', latitude: 3.1390, longitude: 101.6869, isTurkey: false),
    OfflineCityEntry(id: 'id_jakarta', name: 'Cakarta', nameEn: 'Jakarta', nameAr: 'جاكرتا', countryName: 'Endonezya', countryNameEn: 'Indonesia', countryNameAr: 'إندونيسيا', latitude: -6.2088, longitude: 106.8456, isTurkey: false),
  ];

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

  /// Accent- and script-insensitive search across Turkish, English, and Arabic names.
  static List<OfflineCityEntry> search(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return entries;
    }

    if (QuranSearchService.containsArabicScript(trimmed)) {
      final normalized = QuranSearchService.normalizeArabic(trimmed);
      if (normalized.isEmpty) {
        return entries;
      }
      return entries.where((entry) {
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
      return entries;
    }

    return entries.where((entry) {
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
