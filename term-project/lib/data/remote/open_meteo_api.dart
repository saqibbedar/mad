import 'dart:async';

import 'package:http/http.dart' as http;

import '../../domain/repositories/weather_repository.dart';

/// Downloads forecasts from Open-Meteo. It needs no API key.
class OpenMeteoApi {
  OpenMeteoApi(this._client);

  static const _timeout = Duration(seconds: 8);

  final http.Client _client;

  /// The raw JSON answer. Throws [WeatherUnavailable].
  Future<String> forecast({required double lat, required double lng}) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '$lat',
      'longitude': '$lng',
      'current':
          'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,'
          'precipitation_sum,precipitation_probability_max,wind_speed_10m_max',
      'timezone': 'auto',
      'forecast_days': '7',
    });
    try {
      final response = await _client.get(uri).timeout(_timeout);
      if (response.statusCode != 200) {
        throw WeatherUnavailable('server said ${response.statusCode}');
      }
      return response.body;
    } on TimeoutException {
      throw const WeatherUnavailable('timed out');
    } on http.ClientException catch (e) {
      throw WeatherUnavailable('no connection: ${e.message}');
    }
  }
}
