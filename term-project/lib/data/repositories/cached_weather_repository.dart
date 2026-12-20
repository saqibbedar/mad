import 'package:drift/drift.dart';

import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../local/app_database.dart';
import '../remote/open_meteo_api.dart';
import '../remote/weather_mapper.dart';

/// Open-Meteo in front, SQLite behind it.
class CachedWeatherRepository implements WeatherRepository {
  CachedWeatherRepository(this._db, this._api, {this.now = DateTime.now});

  final AppDatabase _db;
  final OpenMeteoApi _api;
  final DateTime Function() now;

  @override
  Future<Weather?> cached({required double lat, required double lng}) async {
    final row = await (_db.select(
      _db.weatherCache,
    )..where((t) => t.lat.equals(lat) & t.lng.equals(lng))).getSingleOrNull();
    if (row == null) return null;
    try {
      return parseWeather(row.payloadJson, row.lastUpdated);
    } on FormatException {
      return null; // Unreadable, so the same as not having one.
    }
  }

  @override
  Future<Weather> fetch({required double lat, required double lng}) async {
    final body = await _api.forecast(lat: lat, lng: lng);
    final fetchedAt = now();
    final Weather weather;
    try {
      // Parsed before saving, so a bad answer never replaces a good forecast.
      weather = parseWeather(body, fetchedAt);
    } on FormatException catch (e) {
      throw WeatherUnavailable('bad answer: ${e.message}');
    }
    await _db
        .into(_db.weatherCache)
        .insertOnConflictUpdate(
          WeatherCacheCompanion.insert(
            lat: lat,
            lng: lng,
            payloadJson: body,
            lastUpdated: fetchedAt,
          ),
        );
    return weather;
  }
}
