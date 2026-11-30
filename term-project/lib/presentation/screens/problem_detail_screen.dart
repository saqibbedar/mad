import 'package:flutter/material.dart';

import '../../app/sample_data.dart';
import '../widgets/shared_components.dart';

class ProblemDetailScreen extends StatelessWidget {
  const ProblemDetailScreen({super.key, this.id = 1});

  final int id;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = sampleProblems.firstWhere(
      (p) => p.id == id,
      orElse: () => sampleProblems.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(item.urduTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ImagePlaceholder(
              icon: item.icon,
              label: 'full photo',
              height: 200,
              backgroundColor: item.accentColor.withValues(alpha: 0.12),
              foregroundColor: item.accentColor,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  avatar: Icon(
                    item.isSynced ? Icons.cloud_done_outlined : Icons.schedule,
                    size: 16,
                  ),
                  label: Text(item.isSynced ? 'synced' : 'pending'),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${item.dateLabel} · ${item.cropUrdu}',
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const SectionTitle(title: 'اس دن کا موسم'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: _MiniWeatherStat(
                        value: '${item.windKmh} km/h',
                        label: 'ہوا',
                      ),
                    ),
                    Expanded(
                      child: _MiniWeatherStat(
                        value: '${item.rainMm} mm',
                        label: 'بارش',
                      ),
                    ),
                    Expanded(
                      child: _MiniWeatherStat(
                        value: '${item.humidityPct}%',
                        label: 'نمی',
                      ),
                    ),
                    Expanded(
                      child: _MiniWeatherStat(
                        value: '${item.tempC}°',
                        label: 'درجہ حرارت',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const SectionTitle(title: 'عام احتیاطی تدابیر'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final tip in sampleHygieneTips)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Flexible(
                              child: Text(
                                tip,
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.check_circle_outline,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      'field hygiene only — never a chemical, brand, dose or ratio',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const AdvisorDisclaimer(),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.phone_outlined),
              label: const Text('رابطہ کریں · Consult Extension Officer'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniWeatherStat extends StatelessWidget {
  const _MiniWeatherStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
