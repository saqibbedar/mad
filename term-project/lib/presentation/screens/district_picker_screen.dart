import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class DistrictPickerScreen extends ConsumerStatefulWidget {
  const DistrictPickerScreen({super.key});

  @override
  ConsumerState<DistrictPickerScreen> createState() =>
      _DistrictPickerScreenState();
}

class _DistrictPickerScreenState extends ConsumerState<DistrictPickerScreen> {
  String _query = '';
  DistrictOption? _selected;

  @override
  void initState() {
    super.initState();
    _selected = ref.read(locationProvider).selectedDistrict;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = _selected ?? ref.watch(locationProvider).selectedDistrict;
    final filtered = sampleDistricts.where((d) {
      if (_query.trim().isEmpty) return true;
      final q = _query.trim().toLowerCase();
      return d.englishName.toLowerCase().contains(q) || d.urduName.contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ضلع / تحصیل'),
      ),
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
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text(
                        'کوئی ضلع نہیں ملا · No district found',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Gap.m,
                        vertical: Gap.s,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final d = filtered[i];
                        final isSelected = d.id == selected.id;
                        return AppCard(
                          title: d.urduName,
                          subtitle: isSelected
                              ? '${d.englishName} — selected'
                              : d.englishName,
                          icon: Icons.location_city,
                          iconColor:
                              isSelected ? theme.colorScheme.primary : null,
                          trailing: Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                          onTap: () => setState(() => _selected = d),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.m),
              child: PrimaryButton(
                label: 'تصدیق کریں',
                icon: Icons.check,
                onPressed: () {
                  ref.read(locationProvider.notifier).selectDistrict(selected);
                  context.go('/');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
