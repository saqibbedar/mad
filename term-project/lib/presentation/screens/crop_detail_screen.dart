import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class CropDetailScreen extends ConsumerWidget {
  const CropDetailScreen({super.key, this.id = 1});

  final int id;

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    CropItem crop,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('${crop.urduName} (${crop.englishName})'),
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
      ref.read(cropsProvider.notifier).remove(crop.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final crops = ref.watch(cropsProvider);
    final crop = crops.where((c) => c.id == id).firstOrNull;

    if (crop == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('فصل کی تفصیل')),
        body: const ScreenBody(
          child: Center(child: Text('Item not found')),
        ),
      );
    }

    const stages = ['بوائی', 'بڑھوتری', 'پھول آنا', 'کٹائی'];

    return Scaffold(
      appBar: AppBar(
        title: Text(crop.urduName),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: () => _confirmDelete(context, ref, crop),
          ),
        ],
      ),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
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
                          const SizedBox(height: Gap.s),
                          Text(
                            'موجودہ مرحلہ: ${crop.stageUrdu}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Gap.s),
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
            const SizedBox(height: Gap.m),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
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
                          const SizedBox(height: Gap.s),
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
            const SizedBox(height: Gap.m),
            PrimaryButton(
              label: 'اگلا مرحلہ · Advance stage',
              icon: Icons.skip_next_outlined,
              onPressed: () =>
                  ref.read(cropsProvider.notifier).advanceStage(crop.id),
            ),
            const SizedBox(height: Gap.m),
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
            const SizedBox(height: Gap.s),
            const AdvisorDisclaimer(),
          ],
        ),
      ),
    );
  }
}
