import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/problem_log.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/async_body.dart';
import '../widgets/confirm_delete.dart';
import '../widgets/ltr_text.dart';
import '../widgets/problem_photo.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/sync_label.dart';
import '../widgets/write_feedback.dart';

class ProblemDetailScreen extends ConsumerWidget {
  const ProblemDetailScreen({super.key, required this.id});

  final String id;

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ProblemLog log,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(problemsRepositoryProvider);
    final name = problemCategory(log.category).urduTitle;
    if (!await confirmDelete(context, name)) return;
    final deleted = await tryWrite(messenger, () => repository.remove(log.id));
    if (deleted && context.mounted) {
      context.canPop() ? context.pop() : context.go('/problems');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final problems = ref.watch(problemsProvider);
    final log = problems.value?.where((p) => p.id == id).firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          log == null
              ? 'مسئلے کی تفصیل'
              : problemCategory(log.category).urduTitle,
        ),
        actions: [
          if (log != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'حذف کریں',
              onPressed: () => _delete(context, ref, log),
            ),
        ],
      ),
      body: ScreenBody(
        child: AsyncBody(
          value: problems,
          onRetry: () => ref.invalidate(problemsProvider),
          data: (_) => log == null
              ? const Center(child: Text('ریکارڈ نہیں ملا · Item not found'))
              : _Details(log: log),
        ),
      ),
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details({required this.log});

  final ProblemLog log;

  static const _helpline = '0800-17000';

  /// Marked as left-to-right. Inside Urdu text it would read 17000-0800.
  static const _helplineLabel = '\u2066$_helpline\u2069';

  Future<void> _call(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    if (await ref.read(phoneDiallerProvider).open(_helpline)) return;
    messenger.showSnackBar(
      const SnackBar(content: Text('زرعی ہیلپ لائن: $_helplineLabel')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final category = problemCategory(log.category);
    final weather = log.weather;

    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        ProblemPhoto(
          path: log.photoPath,
          width: double.infinity,
          height: 280,
          placeholder: ImagePlaceholder(
            icon: category.icon,
            label: 'تصویر نہیں ہے',
            height: 200,
            backgroundColor: category.color.withValues(alpha: 0.12),
            foregroundColor: category.color,
          ),
        ),
        const SizedBox(height: Gap.s),
        Row(
          children: [
            Expanded(
              child: Text(
                problemSubtitle(log),
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: Gap.s),
            Chip(
              avatar: Icon(syncIcon(log.syncStatus), size: 16),
              label: Text(syncLabel(log.syncStatus)),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        if (log.note != null) ...[
          const SizedBox(height: Gap.s),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: Text(log.note!, style: theme.textTheme.bodyLarge),
            ),
          ),
        ],
        const SizedBox(height: Gap.m),
        const SectionTitle(title: 'اس دن کا موسم'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: weather == null
                ? const Text('اس دن کا موسم محفوظ نہیں')
                : Row(
                    children: [
                      _Stat('${weather.tempC.round()}°', 'درجہ حرارت'),
                      _Stat(
                        weather.humidityPct == null
                            ? '—'
                            : '${weather.humidityPct}%',
                        'نمی',
                      ),
                      _Stat('${weather.rainMm} mm', 'بارش'),
                      _Stat('${weather.windKmh.round()} km/h', 'ہوا'),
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
              children: [
                // Field hygiene only: never a chemical, brand, dose or ratio.
                for (final tip in hygieneTips)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 20,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: Gap.s),
                        Expanded(
                          child: Text(tip, style: theme.textTheme.bodyLarge),
                        ),
                      ],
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
          onPressed: () => _call(context, ref),
          icon: const Icon(Icons.phone_outlined),
          label: const Text('زرعی ہیلپ لائن · $_helplineLabel'),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: [
          LtrText(
            value,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
