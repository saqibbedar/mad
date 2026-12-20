import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../domain/entities/weather.dart';
import '../catalog.dart';
import '../widgets/ltr_text.dart';
import '../widgets/screen_body.dart';
import '../widgets/weather_body.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سات دن کا موسم')),
      body: ScreenBody(
        child: WeatherBody(
          builder: (weather, now) => [
            for (final (i, day) in weather.daysFrom(now).indexed)
              _DayCard(day: day, isToday: i == 0),
          ],
        ),
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.isToday});

  final DailyWeather day;
  final bool isToday;

  int get _drops => switch (day.rainChancePct) {
    >= 75 => 3,
    >= 50 => 2,
    >= 20 => 1,
    _ => 0,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;
    return Card(
      margin: const EdgeInsets.only(bottom: Gap.s),
      child: Padding(
        padding: const EdgeInsets.all(Gap.m),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isToday ? 'آج' : formatWeekday(day.date),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    day.condition.urdu,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(day.condition.icon, color: color),
            const SizedBox(width: Gap.m),
            Semantics(
              label: 'بارش ${day.rainChancePct}%',
              child: SizedBox(
                width: 48,
                child: Row(
                  children: [
                    for (var i = 0; i < _drops; i++)
                      Icon(Icons.water_drop, size: 16, color: color),
                  ],
                ),
              ),
            ),
            const SizedBox(width: Gap.m),
            LtrText(
              '${day.highC.round()}° / ${day.lowC.round()}°',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
