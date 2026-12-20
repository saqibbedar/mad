import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../providers.dart';
import '../sample_weather.dart';
import '../widgets/ltr_text.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class ForecastScreen extends ConsumerWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final lastUpdated = ref.watch(homeProvider).lastUpdatedLabel;
    return Scaffold(
      appBar: AppBar(title: const Text('سات دن کا موسم')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            LastUpdatedBanner(label: lastUpdated),
            const SizedBox(height: Gap.m),
            for (final day in sampleWeeklyForecast)
              Card(
                margin: const EdgeInsets.only(bottom: Gap.s),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Gap.m,
                    vertical: Gap.m,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              day.urduDay,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              day.englishDay,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Icon(day.icon, color: theme.colorScheme.primary),
                      const SizedBox(width: Gap.m),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          day.rainDrops,
                          (_) => Icon(
                            Icons.water_drop,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: Gap.m),
                      LtrText(
                        '${day.highC}° / ${day.lowC}°',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
