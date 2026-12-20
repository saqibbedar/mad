import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/crop_progress.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/async_body.dart';
import '../widgets/card_list.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/swipe_to_delete.dart';

class MyCropsScreen extends ConsumerWidget {
  const MyCropsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('میری فصلیں'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'ترتیبات',
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ScreenBody(
        maxWidth: 960,
        child: AsyncBody(
          value: ref.watch(cropsProvider),
          onRetry: () => ref.invalidate(cropsProvider),
          data: (crops) => crops.isEmpty
              ? const _NoCrops()
              : CardList(
                  itemCount: crops.length,
                  cardHeight: 128,
                  itemBuilder: (context, i) => _CropCard(
                    key: ValueKey(crops[i].crop.id),
                    progress: crops[i],
                  ),
                ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'فصل شامل کریں',
        onPressed: () => context.push('/crops/add'),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }
}

class _NoCrops extends StatelessWidget {
  const _NoCrops();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Gap.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.eco_outlined,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: Gap.m),
            Text(
              'پہلی فصل شامل کریں · Tap + to add one',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _CropCard extends ConsumerWidget {
  const _CropCard({super.key, required this.progress});

  final CropProgress progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final crop = progress.crop;
    final option = cropOption(crop.cropType);
    final repository = ref.read(cropsRepositoryProvider);

    return SwipeToDelete(
      label: option.urduName,
      onDelete: () => repository.remove(crop.id),
      onUndo: () => repository.restore(crop.id),
      child: Card(
        margin: const EdgeInsets.only(bottom: Gap.s),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => context.push('/crops/${crop.id}'),
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(
                        option.icon,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: Gap.s),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            option.urduName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'بوائی: ${formatDate(crop.sowingDate)}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Gap.s),
                    Chip(
                      label: Text(progress.stage.urdu),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                const SizedBox(height: Gap.s),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress.fraction,
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
