// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_meteo_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenMeteoResponse _$OpenMeteoResponseFromJson(Map<String, dynamic> json) =>
    _OpenMeteoResponse(
      current: OpenMeteoCurrent.fromJson(
        json['current'] as Map<String, dynamic>,
      ),
      daily: OpenMeteoDaily.fromJson(json['daily'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OpenMeteoResponseToJson(_OpenMeteoResponse instance) =>
    <String, dynamic>{'current': instance.current, 'daily': instance.daily};

_OpenMeteoCurrent _$OpenMeteoCurrentFromJson(Map<String, dynamic> json) =>
    _OpenMeteoCurrent(
      temperature: (json['temperature_2m'] as num).toDouble(),
      humidity: (json['relative_humidity_2m'] as num).toDouble(),
      windSpeed: (json['wind_speed_10m'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toInt(),
    );

Map<String, dynamic> _$OpenMeteoCurrentToJson(_OpenMeteoCurrent instance) =>
    <String, dynamic>{
      'temperature_2m': instance.temperature,
      'relative_humidity_2m': instance.humidity,
      'wind_speed_10m': instance.windSpeed,
      'weather_code': instance.weatherCode,
    };

_OpenMeteoDaily _$OpenMeteoDailyFromJson(Map<String, dynamic> json) =>
    _OpenMeteoDaily(
      time: (json['time'] as List<dynamic>)
          .map((e) => DateTime.parse(e as String))
          .toList(),
      weatherCode: (json['weather_code'] as List<dynamic>)
          .map((e) => (e as num?)?.toInt())
          .toList(),
      maxTemperature: (json['temperature_2m_max'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      minTemperature: (json['temperature_2m_min'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      precipitation: (json['precipitation_sum'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
      precipitationProbability:
          (json['precipitation_probability_max'] as List<dynamic>)
              .map((e) => (e as num?)?.toDouble())
              .toList(),
      maxWindSpeed: (json['wind_speed_10m_max'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
    );

Map<String, dynamic> _$OpenMeteoDailyToJson(_OpenMeteoDaily instance) =>
    <String, dynamic>{
      'time': instance.time.map((e) => e.toIso8601String()).toList(),
      'weather_code': instance.weatherCode,
      'temperature_2m_max': instance.maxTemperature,
      'temperature_2m_min': instance.minTemperature,
      'precipitation_sum': instance.precipitation,
      'precipitation_probability_max': instance.precipitationProbability,
      'wind_speed_10m_max': instance.maxWindSpeed,
    };
