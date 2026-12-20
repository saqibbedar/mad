import '../entities/weather.dart';

enum FarmingAdvice { delayIrrigation, avoidSpraying, irrigate, noRisk }

/// The advice rules of SRS FR-3.2, applied to one day.
class GetFarmingAdvice {
  const GetFarmingAdvice();

  static const rainChanceLimit = 60;
  static const windLimitKmh = 20;
  static const heatLimitC = 40;

  List<FarmingAdvice> call(DailyWeather day) {
    final rainLikely = day.rainChancePct >= rainChanceLimit;
    final advice = [
      if (rainLikely) FarmingAdvice.delayIrrigation,
      if (day.maxWindKmh >= windLimitKmh) FarmingAdvice.avoidSpraying,
      // Never "irrigate" and "delay irrigation" on the same day.
      if (day.highC >= heatLimitC && !rainLikely) FarmingAdvice.irrigate,
    ];
    return advice.isEmpty ? const [FarmingAdvice.noRisk] : advice;
  }
}
