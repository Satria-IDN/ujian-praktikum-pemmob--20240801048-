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
      return await _ambilPosisi().timeout(
        const Duration(seconds: 5),
        onTimeout: _fallback,
      );
    } catch (_) {
      return _fallback();
    }
  }

  Future<HasilLokasi> _ambilPosisi() async {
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
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 4),
      ),
    );
    return HasilLokasi(
      latitude: posisi.latitude,
      longitude: posisi.longitude,
    );
  }

  HasilLokasi _fallback() {
    return const HasilLokasi(
      latitude: AppConfig.fallbackLatitude,
      longitude: AppConfig.fallbackLongitude,
      isFallback: true,
    );
  }
}
