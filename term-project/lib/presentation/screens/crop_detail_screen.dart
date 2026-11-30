import 'package:flutter/material.dart';

import '../../app/sample_data.dart';
import '../widgets/app_card.dart';
import '../widgets/shared_components.dart';

class CropDetailScreen extends StatelessWidget {
  const CropDetailScreen({super.key, this.id = 1});

  final int id;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final crop = sampleCrops.firstWhere(
      (c) => c.id == id,
      orElse: () => sampleCrops.first,
    );
    const stages = ['بوائی', 'بڑھوتری', 'پھول آنا', 'کٹائی'];

    return Scaffold(
      appBar: AppBar(
        title: Text(crop.urduName),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'sown ${crop.sownDateLabel} · day ${crop.daysSinceSowing}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'موجودہ مرحلہ: ${crop.stageUrdu}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(
                        crop.icon,
                        size: 28,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: List.generate(stages.length, (i) {
                    final completed = i < crop.stageIndex;
                    final active = i == crop.stageIndex;
                    return Expanded(
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: completed
                                ? theme.colorScheme.primary
                                : active
                                    ? theme.colorScheme.primaryContainer
                                    : theme.colorScheme.surfaceContainerHighest,
                            child: Icon(
                              completed ? Icons.check : Icons.circle,
                              size: 14,
                              color: completed
                                  ? theme.colorScheme.onPrimary
                                  : active
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            stages[i],
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight:
                                  active ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const SectionTitle(title: 'آنے والے کام'),
            for (final m in crop.milestones)
              AppCard(
                title: m.urduTitle,
                subtitle: m.englishSubtitle,
                icon: m.icon,
                trailing: m.hasReminder
                    ? const Icon(Icons.notifications_active_outlined)
                    : const SizedBox.shrink(),
              ),
            const SizedBox(height: 12),
            const AdvisorDisclaimer(),
          ],
        ),
      ),
    );
  }
}
