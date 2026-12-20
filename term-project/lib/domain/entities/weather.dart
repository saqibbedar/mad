enum WeatherCondition { clear, cloudy, fog, rain, snow, thunderstorm }

/// What the weather was at the moment it was fetched.
class CurrentWeather {
  const CurrentWeather({
    required this.tempC,
    required this.humidityPct,
    required this.windKmh,
    required this.condition,
  });

  final double tempC;
  final int humidityPct;
  final double windKmh;
  final WeatherCondition condition;
}

class DailyWeather {
  const DailyWeather({
    required this.date,
    required this.condition,
    required this.highC,
    required this.lowC,
    required this.rainChancePct,
    required this.rainMm,
    required this.maxWindKmh,
  });

  final DateTime date;
  final WeatherCondition condition;
  final double highC;
  final double lowC;
  final int rainChancePct;
  final double rainMm;
  final double maxWindKmh;
}

/// One saved forecast. It may be old, so always ask it for a given time.
class Weather {
  const Weather({
    required this.fetchedAt,
    required this.current,
    required this.days,
  });

  /// How long a forecast is reused before asking the server again.
  static const freshFor = Duration(hours: 3);

  /// After this, "current" values say too little about now to be shown.
  static const currentFor = Duration(hours: 6);

  final DateTime fetchedAt;
  final CurrentWeather current;
  final List<DailyWeather> days;

  // A negative age means the phone's clock was changed: treat it as old.
  bool _youngerThan(Duration limit, DateTime now) {
    final age = now.difference(fetchedAt);
    return !age.isNegative && age < limit;
  }

  bool isFresh(DateTime now) => _youngerThan(freshFor, now);

  CurrentWeather? currentAt(DateTime now) =>
      _youngerThan(currentFor, now) ? current : null;

  /// Today and later. Empty when the forecast is too old to be useful.
  List<DailyWeather> daysFrom(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return days.where((d) => !d.date.isBefore(today)).toList();
  }

  DailyWeather? today(DateTime now) {
    final first = daysFrom(now).firstOrNull;
    return first != null && first.date.day == now.day ? first : null;
  }
}
