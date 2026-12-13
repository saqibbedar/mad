import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class MyCropsScreen extends ConsumerWidget {
  const MyCropsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final crops = ref.watch(cropsProvider);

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
        child: crops.isEmpty
            ? Center(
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
                        'ابھی کوئی فصل شامل نہیں · Tap + to add one',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              )
            : LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth > 900
                      ? 3
                      : constraints.maxWidth > 600
                          ? 2
                          : 1;
                  if (cols == 1) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(Gap.m),
                      itemCount: crops.length,
                      itemBuilder: (context, i) => _DismissibleCropCard(
                        crop: crops[i],
                      ),
                    );
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.all(Gap.m),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      crossAxisSpacing: Gap.m,
                      mainAxisSpacing: Gap.s,
                      mainAxisExtent: 128,
                    ),
                    itemCount: crops.length,
                    itemBuilder: (context, i) => _DismissibleCropCard(
                      crop: crops[i],
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/crops/add'),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
    );
  }
}

class _DismissibleCropCard extends ConsumerWidget {
  const _DismissibleCropCard({required this.crop});

  final CropItem crop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Dismissible(
      key: ValueKey(crop.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: Gap.s),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: Gap.m),
        decoration: BoxDecoration(
          color: theme.colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          Icons.delete_outline,
          color: theme.colorScheme.onErrorContainer,
        ),
      ),
      onDismissed: (_) {
        ref.read(cropsProvider.notifier).remove(crop.id);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('${crop.urduName} removed'),
              action: SnackBarAction(
                label: 'Undo',
                onPressed: () => ref.read(cropsProvider.notifier).restore(crop),
              ),
            ),
          );
      },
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
                    Chip(
                      label: Text(crop.stageUrdu),
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: Gap.s),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            crop.urduName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${crop.englishName} · sown ${crop.sownDateLabel}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: Gap.s),
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(
                        crop.icon,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Gap.s),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: crop.progress,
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
