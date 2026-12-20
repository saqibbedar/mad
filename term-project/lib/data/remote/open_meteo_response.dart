import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_meteo_response.freezed.dart';
part 'open_meteo_response.g.dart';

/// The parts of an Open-Meteo `/v1/forecast` answer that the app asks for.
@freezed
abstract class OpenMeteoResponse with _$OpenMeteoResponse {
  const factory OpenMeteoResponse({
    required OpenMeteoCurrent current,
    required OpenMeteoDaily daily,
  }) = _OpenMeteoResponse;

  factory OpenMeteoResponse.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoResponseFromJson(json);
}

@freezed
abstract class OpenMeteoCurrent with _$OpenMeteoCurrent {
  const factory OpenMeteoCurrent({
    @JsonKey(name: 'temperature_2m') required double temperature,
    @JsonKey(name: 'relative_humidity_2m') required double humidity,
    @JsonKey(name: 'wind_speed_10m') required double windSpeed,
    @JsonKey(name: 'weather_code') required int weatherCode,
  }) = _OpenMeteoCurrent;

  factory OpenMeteoCurrent.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoCurrentFromJson(json);
}

/// Parallel lists: index 0 of each describes the first day. The server sends
/// null where it has no value.
@freezed
abstract class OpenMeteoDaily with _$OpenMeteoDaily {
  const factory OpenMeteoDaily({
    required List<DateTime> time,
    @JsonKey(name: 'weather_code') required List<int?> weatherCode,
    @JsonKey(name: 'temperature_2m_max') required List<double?> maxTemperature,
    @JsonKey(name: 'temperature_2m_min') required List<double?> minTemperature,
    @JsonKey(name: 'precipitation_sum') required List<double?> precipitation,
    @JsonKey(name: 'precipitation_probability_max')
    required List<double?> precipitationProbability,
    @JsonKey(name: 'wind_speed_10m_max') required List<double?> maxWindSpeed,
  }) = _OpenMeteoDaily;

  factory OpenMeteoDaily.fromJson(Map<String, dynamic> json) =>
      _$OpenMeteoDailyFromJson(json);
}
