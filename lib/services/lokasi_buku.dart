import 'package:geolocator/geolocator.dart';
import '../config.dart';

class HasilLokasi {
  final double latitude;
  final double longitude;
  final bool isFallback;

  const HasilLokasi({
    required this.latitude,
    required this.longitude,
    this.isFallback = false,
  });
}

class LokasiBuku {
  Future<HasilLokasi> ambilLokasi() async {
    try {
      final aktif = await Geolocator.isLocationServiceEnabled();
      if (!aktif) return _fallback();

      var izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.denied) {
        izin = await Geolocator.requestPermission();
      }
      if (izin == LocationPermission.denied ||
          izin == LocationPermission.deniedForever) {
        return _fallback();
      }

      final posisi = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
      return HasilLokasi(
        latitude: posisi.latitude,
        longitude: posisi.longitude,
      );
    } catch (_) {
      return _fallback();
    }
  }

  HasilLokasi _fallback() {
    return const HasilLokasi(
      latitude: AppConfig.fallbackLatitude,
      longitude: AppConfig.fallbackLongitude,
      isFallback: true,
    );
  }
}
