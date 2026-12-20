import 'package:crop_and_weather_advisor/domain/entities/weather.dart';
import 'package:crop_and_weather_advisor/domain/usecases/get_farming_advice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<FarmingAdvice> advice({
    int rain = 0,
    double wind = 0,
    double high = 30,
  }) => const GetFarmingAdvice()(
    DailyWeather(
      date: DateTime(2026),
      condition: WeatherCondition.clear,
      highC: high,
      lowC: 20,
      rainChancePct: rain,
      rainMm: 0,
      maxWindKmh: wind,
    ),
  );

  test('each rule starts exactly at its limit', () {
    expect(advice(rain: 59), [FarmingAdvice.noRisk]);
    expect(advice(rain: 60), [FarmingAdvice.delayIrrigation]);
    expect(advice(wind: 19.9), [FarmingAdvice.noRisk]);
    expect(advice(wind: 20), [FarmingAdvice.avoidSpraying]);
    expect(advice(high: 39.9), [FarmingAdvice.noRisk]);
    expect(advice(high: 40), [FarmingAdvice.irrigate]);
  });

  test('rain and wind can both apply', () {
    expect(advice(rain: 80, wind: 30), [
      FarmingAdvice.delayIrrigation,
      FarmingAdvice.avoidSpraying,
    ]);
  });

  test('a hot day with rain coming never says both irrigate and wait', () {
    expect(advice(rain: 80, high: 44), [FarmingAdvice.delayIrrigation]);
  });
}
