import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/region.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/app_card.dart';
import '../widgets/async_body.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/write_feedback.dart';

/// Saves a district as the farm location, then closes with `true`.
class DistrictPickerScreen extends ConsumerStatefulWidget {
  const DistrictPickerScreen({super.key});

  @override
  ConsumerState<DistrictPickerScreen> createState() =>
      _DistrictPickerScreenState();
}

class _DistrictPickerScreenState extends ConsumerState<DistrictPickerScreen> {
  String _query = '';
  Province? _province; // Null shows all of Pakistan.
  Region? _picked;

  Future<void> _confirm() async {
    final region = _picked;
    // Nothing new was picked, so an exact GPS position is not overwritten.
    if (region == null) return _close();
    final saved = await tryWrite(
      ScaffoldMessenger.of(context),
      () => ref.read(profileRepositoryProvider).saveRegion(region),
    );
    if (saved && mounted) _close();
  }

  void _close() => context.canPop() ? context.pop(true) : context.go('/');

  // Spaces are ignored, so "Arif Wala" finds Arifwala.
  String _searchable(String s) => s.toLowerCase().replaceAll(' ', '');

  List<Region> _matching(List<Region> regions) {
    final q = _searchable(_query);
    return regions
        .where(
          (r) =>
              (_province == null || r.province == _province) &&
              (_searchable(r.englishName).contains(q) ||
                  _searchable(r.urduName).contains(q)),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = _picked ?? ref.watch(profileProvider).value?.region;

    return Scaffold(
      appBar: AppBar(title: const Text('ضلع / تحصیل')),
      body: ScreenBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, Gap.s),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: 'تلاش کریں · Search districts',
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: Gap.m),
              child: Row(
                spacing: Gap.s,
                children: [
                  for (final province in [null, ...Province.values])
                    ChoiceChip(
                      label: Text(province?.urduLabel ?? 'پورا پاکستان'),
                      selected: province == _province,
                      onSelected: (_) => setState(() => _province = province),
                    ),
                ],
              ),
            ),
            Expanded(
              child: AsyncBody(
                value: ref.watch(regionsProvider),
                onRetry: () => ref.invalidate(regionsProvider),
                data: (regions) {
                  final matching = _matching(regions);
                  if (matching.isEmpty) {
                    return const Center(
                      child: Text('کوئی مقام نہیں ملا · No place found'),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Gap.m,
                      vertical: Gap.s,
                    ),
                    itemCount: matching.length,
                    itemBuilder: (context, i) {
                      final region = matching[i];
                      final isSelected = region.id == selected?.id;
                      final color = isSelected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant;
                      return AppCard(
                        title: region.urduName,
                        subtitle:
                            '${region.englishName} · '
                            '${region.province.englishLabel}',
                        icon: Icons.location_city,
                        iconColor: color,
                        trailing: Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: color,
                        ),
                        onTap: () => setState(() => _picked = region),
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: PrimaryButton(
                label: 'تصدیق کریں',
                icon: Icons.check,
                onPressed: selected == null ? null : _confirm,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
