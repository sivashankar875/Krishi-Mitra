import 'package:geolocator/geolocator.dart';

/// Gets the device's current GPS location, with permission handling.
/// Falls back to a default location (New Delhi) if permission is denied
/// or location services are off, so weather still loads with *something*
/// rather than crashing.
class LocationService {
  static const double _fallbackLat = 28.6139; // New Delhi
  static const double _fallbackLon = 77.2090;

  static Future<({double lat, double lon, bool isFallback})>
      getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return (lat: _fallbackLat, lon: _fallbackLon, isFallback: true);
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (lat: _fallbackLat, lon: _fallbackLon, isFallback: true);
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );
      return (lat: position.latitude, lon: position.longitude, isFallback: false);
    } catch (_) {
      return (lat: _fallbackLat, lon: _fallbackLon, isFallback: true);
    }
  }
}