enum LocationFailureReason { denied, deniedForever, gpsOff, notFound }

class LocationFailure implements Exception {
  const LocationFailure(this.reason);

  final LocationFailureReason reason;
}

abstract class LocationService {
  /// Where the phone is now. Asks for permission when needed and throws
  /// [LocationFailure] when there is no answer.
  Future<({double lat, double lng})> current();

  /// Opens the phone's settings page that can fix [reason].
  Future<void> openSettings(LocationFailureReason reason);
}
