import '../entities/crop.dart';
import '../entities/problem_log.dart';
import '../repositories/problems_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/weather_repository.dart';

/// Saves a problem together with a copy of today's saved weather.
class LogProblem {
  const LogProblem(
    this._problems,
    this._profile,
    this._weather, {
    this.now = DateTime.now,
  });

  final ProblemsRepository _problems;
  final ProfileRepository _profile;
  final WeatherRepository _weather;
  final DateTime Function() now;

  Future<void> call({
    required String category,
    Crop? crop,
    String? note,
  }) async {
    return _problems.add(
      category: category,
      cropId: crop?.id,
      cropType: crop?.cropType,
      note: note,
      weather: await _snapshot(),
    );
  }

  // Weather is a bonus here: missing it must never stop the log being saved.
  Future<WeatherSnapshot?> _snapshot() async {
    try {
      final farm = await _profile.get();
      if (!farm.hasLocation) return null;
      final weather = await _weather.cached(lat: farm.lat!, lng: farm.lng!);
      final time = now();
      final today = weather?.today(time);
      if (today == null) return null;
      final current = weather!.currentAt(time);
      return WeatherSnapshot(
        tempC: current?.tempC ?? today.highC,
        humidityPct: current?.humidityPct,
        rainMm: today.rainMm,
        windKmh: today.maxWindKmh,
      );
    } on Exception {
      return null;
    }
  }
}
