import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/problem_log.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/async_body.dart';
import '../widgets/card_list.dart';
import '../widgets/primary_button.dart';
import '../widgets/problem_photo.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/swipe_to_delete.dart';
import '../widgets/sync_label.dart';

class ProblemLogScreen extends ConsumerStatefulWidget {
  const ProblemLogScreen({super.key});

  @override
  ConsumerState<ProblemLogScreen> createState() => _ProblemLogScreenState();
}

class _ProblemLogScreenState extends ConsumerState<ProblemLogScreen> {
  String _query = '';

  bool _matches(ProblemLog log) {
    final category = problemCategory(log.category);
    final crop = log.cropType == null ? null : cropOption(log.cropType!);
    final text = [
      category.urduTitle,
      category.englishTitle,
      log.cropDisplayName,
      crop?.englishName,
      log.note,
    ].nonNulls.join(' ').toLowerCase();
    return text.contains(_query.trim().toLowerCase());
  }

  Widget _list(List<ProblemLog> logs) {
    if (logs.isEmpty) return const _NoProblems();
    final matching = logs.where(_matches).toList();
    if (matching.isEmpty) {
      return const Center(
        child: Text('کوئی نتیجہ نہیں ملا · No matching problems'),
      );
    }
    return CardList(
      itemCount: matching.length,
      cardHeight: 108,
      itemBuilder: (context, i) =>
          _ProblemCard(key: ValueKey(matching[i].id), log: matching[i]),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              child: AsyncBody(
                value: ref.watch(problemsProvider),
                onRetry: () => ref.invalidate(problemsProvider),
                data: _list,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
    );
  }
}

class _NoProblems extends StatelessWidget {
  const _NoProblems();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Gap.l),
        child: Column(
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
    );
  }
}

class _ProblemCard extends ConsumerWidget {
  const _ProblemCard({super.key, required this.log});

  final ProblemLog log;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final category = problemCategory(log.category);
    final repository = ref.read(problemsRepositoryProvider);

    return SwipeToDelete(
      label: category.urduTitle,
      onDelete: () => repository.remove(log.id),
      onUndo: () => repository.restore(log.id),
      child: Card(
        margin: const EdgeInsets.only(bottom: Gap.s),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => context.push('/problems/${log.id}'),
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Row(
              children: [
                ProblemPhoto(
                  path: log.photoPath,
                  width: 56,
                  height: 56,
                  placeholder: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(category.icon, size: 28, color: category.color),
                  ),
                ),
                const SizedBox(width: Gap.s),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.urduTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        problemSubtitle(log),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: Gap.s),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      syncIcon(log.syncStatus),
                      size: 20,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      syncLabel(log.syncStatus),
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
