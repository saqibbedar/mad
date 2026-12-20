import 'package:flutter/material.dart';

// Placeholder weather. The Open-Meteo step deletes this file.

enum HomeViewMode { data, loading, empty, error }

class WeatherAdvice {
  const WeatherAdvice({
    required this.urduText,
    required this.englishRule,
    required this.icon,
    required this.severityColor,
  });

  final String urduText;
  final String englishRule;
  final IconData icon;
  final Color severityColor;
}

class DailyForecastItem {
  const DailyForecastItem({
    required this.urduDay,
    required this.englishDay,
    required this.icon,
    required this.rainDrops,
    required this.highC,
    required this.lowC,
  });

  final String urduDay;
  final String englishDay;
  final IconData icon;
  final int rainDrops; // 0..3
  final int highC;
  final int lowC;
}

const sampleTodayAdvices = [
  WeatherAdvice(
    urduText: 'آج بارش کا امکان ہے، آبپاشی روک دیں',
    englishRule: 'rain >= 60% -> delay irrigation',
    icon: Icons.water_drop_outlined,
    severityColor: Color(0xFF1565C0),
  ),
  WeatherAdvice(
    urduText: 'تیز ہوا چلے گی، سپرے نہ کریں',
    englishRule: 'wind >= 20 km/h -> avoid spraying',
    icon: Icons.air,
    severityColor: Color(0xFFEF6C00),
  ),
];

const sampleWeeklyForecast = [
  DailyForecastItem(
    urduDay: 'آج',
    englishDay: 'Today',
    icon: Icons.thunderstorm_outlined,
    rainDrops: 3,
    highC: 38,
    lowC: 24,
  ),
  DailyForecastItem(
    urduDay: 'پیر',
    englishDay: 'Mon',
    icon: Icons.wb_cloudy_outlined,
    rainDrops: 1,
    highC: 36,
    lowC: 23,
  ),
  DailyForecastItem(
    urduDay: 'منگل',
    englishDay: 'Tue',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 37,
    lowC: 22,
  ),
  DailyForecastItem(
    urduDay: 'بدھ',
    englishDay: 'Wed',
    icon: Icons.grain,
    rainDrops: 2,
    highC: 33,
    lowC: 21,
  ),
  DailyForecastItem(
    urduDay: 'جمعرات',
    englishDay: 'Thu',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 35,
    lowC: 22,
  ),
  DailyForecastItem(
    urduDay: 'جمعہ',
    englishDay: 'Fri',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 36,
    lowC: 23,
  ),
  DailyForecastItem(
    urduDay: 'ہفتہ',
    englishDay: 'Sat',
    icon: Icons.wb_cloudy_outlined,
    rainDrops: 1,
    highC: 34,
    lowC: 21,
  ),
];
