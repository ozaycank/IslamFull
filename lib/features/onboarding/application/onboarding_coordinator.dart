import '../../../core/di/injection_container.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../../prayer/shared/infrastructure/datasources/prayer_local_data_source.dart';

class OnboardingPresetCity {
  final String id;
  final String countryName;
  final String countryNameEn;
  final String countryNameAr;
  final double latitude;
  final double longitude;

  const OnboardingPresetCity({
    required this.id,
    required this.countryName,
    required this.countryNameEn,
    required this.countryNameAr,
    required this.latitude,
    required this.longitude,
  });

  String localizedCountry(String languageCode) {
    final code = languageCode.split('_').first.toLowerCase();
    return switch (code) {
      'ar' => countryNameAr,
      'en' => countryNameEn,
      _ => countryName,
    };
  }
}

/// Offline-safe preset city coordinates so new users can configure accurate
/// prayer times immediately without granting GPS permission.
const List<OnboardingPresetCity> kOnboardingPresetCities = [
  OnboardingPresetCity(
    id: 'istanbul',
    countryName: 'Türkiye',
    countryNameEn: 'Türkiye',
    countryNameAr: 'تركيا',
    latitude: 41.0082,
    longitude: 28.9784,
  ),
  OnboardingPresetCity(
    id: 'ankara',
    countryName: 'Türkiye',
    countryNameEn: 'Türkiye',
    countryNameAr: 'تركيا',
    latitude: 39.9334,
    longitude: 32.8597,
  ),
  OnboardingPresetCity(
    id: 'izmir',
    countryName: 'Türkiye',
    countryNameEn: 'Türkiye',
    countryNameAr: 'تركيا',
    latitude: 38.4237,
    longitude: 27.1428,
  ),
  OnboardingPresetCity(
    id: 'makkah',
    countryName: 'Suudi Arabistan',
    countryNameEn: 'Saudi Arabia',
    countryNameAr: 'المملكة العربية السعودية',
    latitude: 21.4225,
    longitude: 39.8262,
  ),
  OnboardingPresetCity(
    id: 'madinah',
    countryName: 'Suudi Arabistan',
    countryNameEn: 'Saudi Arabia',
    countryNameAr: 'المملكة العربية السعودية',
    latitude: 24.5247,
    longitude: 39.5692,
  ),
  OnboardingPresetCity(
    id: 'london',
    countryName: 'Birleşik Krallık',
    countryNameEn: 'United Kingdom',
    countryNameAr: 'المملكة المتحدة',
    latitude: 51.5072,
    longitude: -0.1276,
  ),
];

/// Coordinates first-run onboarding visibility without interrupting existing
/// installations that already configured a prayer location or privacy consent.
class OnboardingCoordinator {
  OnboardingCoordinator._();

  static Future<bool> shouldShowOnboarding() async {
    if (!getIt.isRegistered<SecureStorageService>()) {
      return false;
    }

    try {
      final storage = getIt<SecureStorageService>();

      if (await storage.getOnboardingCompleted()) {
        return false;
      }

      if (await storage.getReligiousProgressConsent()) {
        await storage.setOnboardingCompleted(true);
        return false;
      }

      if (getIt.isRegistered<PrayerLocalDataSource>()) {
        final savedLocation =
            await getIt<PrayerLocalDataSource>().getSelectedLocation();
        if (savedLocation != null) {
          await storage.setOnboardingCompleted(true);
          return false;
        }
      }

      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<String> resolvePostSplashRoute() async {
    final show = await shouldShowOnboarding();
    return show ? AppRoutes.onboarding : AppRoutes.home;
  }

  static Future<void> markCompleted() async {
    if (!getIt.isRegistered<SecureStorageService>()) {
      return;
    }
    try {
      await getIt<SecureStorageService>().setOnboardingCompleted(true);
    } catch (_) {
      // Do not block navigation to Home if storage is temporarily unavailable.
    }
  }
}
