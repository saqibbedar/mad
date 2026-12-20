import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/crop.dart';
import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/crop_progress.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/app_card.dart';
import '../widgets/async_body.dart';
import '../widgets/confirm_delete.dart';
import '../widgets/crop_name_dialog.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/sowing_date_picker.dart';
import '../widgets/write_feedback.dart';

class CropDetailScreen extends ConsumerWidget {
  const CropDetailScreen({super.key, required this.id});

  final String id;

  Future<void> _delete(BuildContext context, WidgetRef ref, Crop crop) async {
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(cropsRepositoryProvider);
    if (!await confirmDelete(context, crop.displayName)) return;
    final deleted = await tryWrite(messenger, () => repository.remove(crop.id));
    if (deleted && context.mounted) {
      context.canPop() ? context.pop() : context.go('/crops');
    }
  }

  Future<void> _editDate(BuildContext context, WidgetRef ref, Crop crop) async {
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(cropsRepositoryProvider);
    final picked = await pickSowingDate(context, crop.sowingDate);
    if (picked == null) return;
    await tryWrite(
      messenger,
      () => repository.updateSowingDate(crop.id, picked),
    );
  }

  Future<void> _editName(BuildContext context, WidgetRef ref, Crop crop) async {
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(cropsRepositoryProvider);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => CropNameDialog(name: crop.cropName ?? ''),
    );
    if (name == null) return;
    await tryWrite(messenger, () => repository.rename(crop.id, name));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final crops = ref.watch(cropsProvider);
    final progress = crops.value?.where((p) => p.crop.id == id).firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(progress?.crop.displayName ?? 'فصل کی تفصیل'),
        actions: [
          if (progress != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'حذف کریں',
              onPressed: () => _delete(context, ref, progress.crop),
            ),
        ],
      ),
      body: ScreenBody(
        child: AsyncBody(
          value: crops,
          onRetry: () => ref.invalidate(cropsProvider),
          data: (_) => progress == null
              ? const Center(child: Text('فصل نہیں ملی · Item not found'))
              : _Details(
                  progress: progress,
                  onEditDate: () => _editDate(context, ref, progress.crop),
                  onEditName: () => _editName(context, ref, progress.crop),
                ),
        ),
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({
    required this.progress,
    required this.onEditDate,
    required this.onEditName,
  });

  final CropProgress progress;
  final VoidCallback onEditDate;
  final VoidCallback onEditName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(Gap.m),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    cropOption(progress.crop.cropType).icon,
                    size: 28,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: Gap.m),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'بوائی: ${formatDate(progress.crop.sowingDate)}'
                        ' · دن ${progress.day}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: Gap.s),
                      Text(
                        'موجودہ مرحلہ: ${progress.stage.urdu}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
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
              children: [
                for (final stage in GrowthStage.values)
                  Expanded(
                    child: _StageDot(stage: stage, current: progress.stage),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Gap.m),
        if (progress.crop.cropType == 'other') ...[
          OutlinedButton.icon(
            onPressed: onEditName,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('فصل کا نام لکھیں · Edit name'),
          ),
          const SizedBox(height: Gap.s),
        ],
        OutlinedButton.icon(
          onPressed: onEditDate,
          icon: const Icon(Icons.edit_calendar_outlined),
          label: const Text('بوائی کی تاریخ بدلیں · Edit date'),
        ),
        const SizedBox(height: Gap.m),
        const SectionTitle(title: 'آنے والے کام'),
        if (progress.upcoming.isEmpty)
          const AppCard(
            title: 'کوئی کام باقی نہیں',
            icon: Icons.check,
            trailing: SizedBox.shrink(),
          ),
        for (final task in progress.upcoming)
          AppCard(
            title: task.kind.urdu,
            subtitle: task.daysLeft == 0 ? 'آج' : '${task.daysLeft} دن بعد',
            icon: task.kind.icon,
            trailing: const SizedBox.shrink(),
          ),
        const SizedBox(height: Gap.s),
        const AdvisorDisclaimer(),
      ],
    );
  }
}

class _StageDot extends StatelessWidget {
  const _StageDot({required this.stage, required this.current});

  final GrowthStage stage;
  final GrowthStage current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final done = stage.index < current.index;
    final active = stage == current;
    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: done
              ? colors.primary
              : active
              ? colors.primaryContainer
              : colors.surfaceContainerHighest,
          child: Icon(
            done ? Icons.check : Icons.circle,
            size: 14,
            color: done
                ? colors.onPrimary
                : active
                ? colors.primary
                : colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: Gap.s),
        Text(
          stage.urdu,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
