import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class ProblemDetailScreen extends ConsumerWidget {
  const ProblemDetailScreen({super.key, this.id = 1});

  final int id;

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    ProblemLogItem item,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('${item.urduTitle} · ${item.cropUrdu}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.pop();
      ref.read(problemsProvider.notifier).remove(item.id);
    }
  }

  void _showConsultDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('زرعی ماہر · Extension Officer'),
        content: const Text(
          'Local Agriculture Helpline: 0800-17000\nShare your recorded photo and weather details with your district officer.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final problems = ref.watch(problemsProvider);
    final item = problems.where((p) => p.id == id).firstOrNull;

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('مسئلے کی تفصیل')),
        body: const ScreenBody(
          child: Center(child: Text('Item not found')),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(item.urduTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: () => _confirmDelete(context, ref, item),
          ),
        ],
      ),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            ImagePlaceholder(
              icon: item.icon,
              label: 'full photo',
              height: 200,
              backgroundColor: item.accentColor.withValues(alpha: 0.12),
              foregroundColor: item.accentColor,
            ),
            const SizedBox(height: Gap.s),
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
                const SizedBox(width: Gap.s),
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
            if (item.note != null) ...[
              const SizedBox(height: Gap.s),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Gap.m),
                  child: Text(
                    item.note!,
                    textAlign: TextAlign.right,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
            const SizedBox(height: Gap.m),
            const SectionTitle(title: 'اس دن کا موسم'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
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
            const SizedBox(height: Gap.m),
            const SectionTitle(title: 'عام احتیاطی تدابیر'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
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
                            const SizedBox(width: Gap.s),
                            Icon(
                              Icons.check_circle_outline,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: Gap.s),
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
            const SizedBox(height: Gap.m),
            const AdvisorDisclaimer(),
            const SizedBox(height: Gap.s),
            OutlinedButton.icon(
              onPressed: () => _showConsultDialog(context),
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
