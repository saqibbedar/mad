import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class ProblemLogScreen extends ConsumerStatefulWidget {
  const ProblemLogScreen({super.key});

  @override
  ConsumerState<ProblemLogScreen> createState() => _ProblemLogScreenState();
}

class _ProblemLogScreenState extends ConsumerState<ProblemLogScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final problems = ref.watch(problemsProvider);
    final filtered = problems.where((item) {
      if (_query.trim().isEmpty) return true;
      final q = _query.trim().toLowerCase();
      return item.urduTitle.toLowerCase().contains(q) ||
          item.cropUrdu.toLowerCase().contains(q) ||
          (item.note?.toLowerCase().contains(q) ?? false);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('مسائل کا ریکارڈ'),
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, Gap.s),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: 'تلاش کریں · Search problems',
                ),
              ),
            ),
            Expanded(
              child: problems.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(Gap.l),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 56,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: Gap.m),
                            Text(
                              'ابھی کوئی ریکارڈ نہیں · No problems logged',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: Gap.m),
                            PrimaryButton(
                              label: 'تصویر لیں · Take photo',
                              icon: Icons.camera_alt_outlined,
                              onPressed: () => context.push('/camera'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : filtered.isEmpty
                      ? Center(
                          child: Text(
                            'کوئی نتیجہ نہیں ملا · No matching problems',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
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
                                itemCount: filtered.length,
                                itemBuilder: (context, i) =>
                                    _DismissibleProblemCard(item: filtered[i]),
                              );
                            }
                            return GridView.builder(
                              padding: const EdgeInsets.all(Gap.m),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: cols,
                                crossAxisSpacing: Gap.m,
                                mainAxisSpacing: Gap.s,
                                mainAxisExtent: 108,
                              ),
                              itemCount: filtered.length,
                              itemBuilder: (context, i) =>
                                  _DismissibleProblemCard(item: filtered[i]),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
    );
  }
}

class _DismissibleProblemCard extends ConsumerWidget {
  const _DismissibleProblemCard({required this.item});

  final ProblemLogItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Dismissible(
      key: ValueKey(item.id),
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
        ref.read(problemsProvider.notifier).remove(item.id);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('${item.urduTitle} removed'),
              action: SnackBarAction(
                label: 'Undo',
                onPressed: () =>
                    ref.read(problemsProvider.notifier).restore(item),
              ),
            ),
          );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: Gap.s),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => context.push('/problems/${item.id}'),
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.isSynced
                          ? Icons.cloud_done_outlined
                          : Icons.schedule,
                      size: 20,
                      color: item.isSynced
                          ? theme.colorScheme.primary
                          : Colors.orange,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.isSynced ? 'synced' : 'pending',
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
                const SizedBox(width: Gap.s),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item.urduTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${item.cropUrdu} · ${item.dateLabel}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: Gap.s),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: item.accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    item.icon,
                    size: 28,
                    color: item.accentColor,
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
