import 'dart:convert';

import '../../domain/entities/weather.dart';
import 'open_meteo_response.dart';

/// Turns an Open-Meteo answer into [Weather]. Throws a [FormatException] for
/// anything that is not a usable forecast.
Weather parseWeather(String body, DateTime fetchedAt) {
  final OpenMeteoResponse response;
  try {
    response = OpenMeteoResponse.fromJson(
      jsonDecode(body) as Map<String, dynamic>,
    );
  } on TypeError catch (e) {
    throw FormatException('Not a forecast: $e');
  }
  final days = _days(response.daily);
  if (days.isEmpty) throw const FormatException('Forecast without days');

  final current = response.current;
  return Weather(
    fetchedAt: fetchedAt,
    current: CurrentWeather(
      tempC: current.temperature,
      humidityPct: current.humidity.round(),
      windKmh: current.windSpeed,
      condition: conditionFromWmo(current.weatherCode),
    ),
    days: days,
  );
}

// A day with a missing value is left out instead of showing a made-up 0.
List<DailyWeather> _days(OpenMeteoDaily daily) {
  final days = <DailyWeather>[];
  for (final (i, date) in daily.time.indexed) {
    if (_at(daily.weatherCode, i) case final code?) {
      final high = _at(daily.maxTemperature, i);
      final low = _at(daily.minTemperature, i);
      final rain = _at(daily.precipitation, i);
      final chance = _at(daily.precipitationProbability, i);
      final wind = _at(daily.maxWindSpeed, i);
      if (high == null ||
          low == null ||
          rain == null ||
          chance == null ||
          wind == null) {
        continue;
      }
      days.add(
        DailyWeather(
          date: date,
          condition: conditionFromWmo(code),
          highC: high,
          lowC: low,
          rainChancePct: chance.round(),
          rainMm: rain,
          maxWindKmh: wind,
        ),
      );
    }
  }
  return days;
}

T? _at<T>(List<T?> values, int i) => i < values.length ? values[i] : null;

/// WMO weather codes, as listed in the Open-Meteo documentation.
WeatherCondition conditionFromWmo(int code) => switch (code) {
  0 || 1 => WeatherCondition.clear,
  2 || 3 => WeatherCondition.cloudy,
  45 || 48 => WeatherCondition.fog,
  >= 51 && <= 67 || >= 80 && <= 82 => WeatherCondition.rain,
  >= 71 && <= 77 || 85 || 86 => WeatherCondition.snow,
  >= 95 && <= 99 => WeatherCondition.thunderstorm,
  _ => WeatherCondition.cloudy,
};
