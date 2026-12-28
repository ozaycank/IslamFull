import '../../../../../core/base/result.dart';
import 'location_service.dart';

typedef GeocodedLocation = ({
  String city,
  String? administrativeArea,
  String country,
});

abstract class LocationGeocodingService {
  Future<Result<GeocodedLocation, LocationFailure>> reverseGeocode(
    double latitude,
    double longitude,
  );
}
