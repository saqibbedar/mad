import 'dart:async';

import 'package:geolocator/geolocator.dart';

import '../../domain/services/location_service.dart';

class GeolocatorLocationService implements LocationService {
  static const _timeLimit = Duration(seconds: 20);

  @override
  Future<({double lat, double lng})> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationFailure(LocationFailureReason.gpsOff);
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationFailure(LocationFailureReason.deniedForever);
    }
    if (permission == LocationPermission.denied) {
      throw const LocationFailure(LocationFailureReason.denied);
    }
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(timeLimit: _timeLimit),
      );
      // About 10 metres: enough for a field, and no more than is needed.
      return (lat: _round(position.latitude), lng: _round(position.longitude));
    } on TimeoutException {
      throw const LocationFailure(LocationFailureReason.notFound);
    } on LocationServiceDisabledException {
      throw const LocationFailure(LocationFailureReason.gpsOff);
    }
  }

  @override
  Future<void> openSettings(LocationFailureReason reason) async {
    if (reason == LocationFailureReason.gpsOff) {
      await Geolocator.openLocationSettings();
    } else {
      await Geolocator.openAppSettings();
    }
  }

  double _round(double degrees) => double.parse(degrees.toStringAsFixed(4));
}
