import '../entities/weather.dart';

/// The forecast could not be fetched: no network, a timeout or a bad answer.
class WeatherUnavailable implements Exception {
  const WeatherUnavailable(this.reason);

  final String reason;

  @override
  String toString() => 'WeatherUnavailable: $reason';
}

abstract class WeatherRepository {
  /// The last saved forecast for this place, or null. Never uses the network.
  Future<Weather?> cached({required double lat, required double lng});

  /// Fetches a new forecast and saves it. Throws [WeatherUnavailable], and
  /// then the saved forecast is left as it was.
  Future<Weather> fetch({required double lat, required double lng});
}
