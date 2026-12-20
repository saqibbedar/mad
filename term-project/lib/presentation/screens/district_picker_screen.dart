import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/region.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/app_card.dart';
import '../widgets/async_body.dart';
import '../widgets/gps_farm.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/write_feedback.dart';

/// Saves a district or the GPS position as the farm, then closes with `true`.
/// Opens at the place that is saved now.
class DistrictPickerScreen extends ConsumerStatefulWidget {
  const DistrictPickerScreen({super.key});

  @override
  ConsumerState<DistrictPickerScreen> createState() =>
      _DistrictPickerScreenState();
}

class _DistrictPickerScreenState extends ConsumerState<DistrictPickerScreen>
    with GpsFarm {
  final _selectedProvince = GlobalKey();
  late final Region? _saved = ref.read(profileProvider).value?.region;
  late Province? _province = _saved?.province; // Null shows all of Pakistan.
  bool _provinceTapped = false;
  String _query = '';
  late Region? _selected = _saved;

  @override
  void initState() {
    super.initState();
    // The row of provinces is wider than a phone.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chip = _selectedProvince.currentContext;
      if (chip != null) Scrollable.ensureVisible(chip, alignment: 0.5);
    });
  }

  void _search(String query) => setState(() {
    _query = query;
    // A search covers the whole country, unless the farmer chose a province.
    if (!_provinceTapped) _province = null;
  });

  Future<void> _useGps() async {
    if (await saveGpsFarm() && mounted) _close();
  }

  Future<void> _confirm() async {
    final region = _selected;
    // Nothing new was picked, so an exact GPS position is not overwritten.
    if (region == null || region.id == _saved?.id) return _close();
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
    final matching = regions
        .where(
          (r) =>
              (_province == null || r.province == _province) &&
              (_searchable(r.englishName).contains(q) ||
                  _searchable(r.urduName).contains(q)),
        )
        .toList();
    // The saved place comes first, so it is seen without scrolling.
    final saved = matching.indexWhere((r) => r.id == _saved?.id);
    if (saved > 0) matching.insert(0, matching.removeAt(saved));
    return matching;
  }

  Widget _gpsCard(ThemeData theme) => AppCard(
    title: locating ? 'مقام تلاش ہو رہا ہے…' : 'جی پی ایس سے مقام لیں',
    subtitle: 'Use my GPS location',
    icon: Icons.my_location,
    iconColor: theme.colorScheme.primary,
    trailing: locating
        ? const SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : null,
    onTap: locating ? null : _useGps,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('ضلع / تحصیل')),
      body: ScreenBody(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Gap.m, Gap.m, Gap.m, Gap.s),
              child: TextField(
                onChanged: _search,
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
                      key: province == _province ? _selectedProvince : null,
                      label: Text(province?.urduLabel ?? 'پورا پاکستان'),
                      selected: province == _province,
                      onSelected: (_) => setState(() {
                        _province = province;
                        _provinceTapped = true;
                      }),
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
                  final gpsRows = _query.isEmpty ? 1 : 0;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Gap.m,
                      vertical: Gap.s,
                    ),
                    itemCount: matching.length + gpsRows,
                    itemBuilder: (context, i) {
                      if (i < gpsRows) return _gpsCard(theme);
                      final region = matching[i - gpsRows];
                      final isSelected = region.id == _selected?.id;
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
                        onTap: () => setState(() => _selected = region),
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
                onPressed: _selected == null || locating ? null : _confirm,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
