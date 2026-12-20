import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/write_feedback.dart';

class FarmLocationScreen extends ConsumerWidget {
  const FarmLocationScreen({super.key});

  // First run continues to Home. Opened from Settings, it returns there.
  void _finish(BuildContext context) =>
      context.canPop() ? context.pop() : context.go('/');

  Future<void> _useGps(BuildContext context, WidgetRef ref) async {
    // Fixed coordinates until the hardware step adds geolocator.
    final saved = await tryWrite(
      ScaffoldMessenger.of(context),
      () => ref
          .read(profileRepositoryProvider)
          .saveGpsLocation(lat: 34.1989, lng: 72.0412),
    );
    if (saved && context.mounted) _finish(context);
  }

  Future<void> _pickDistrict(BuildContext context) async {
    final picked = await context.push<bool>('/districts');
    if (picked == true && context.mounted) _finish(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final profile = ref.watch(profileProvider).value;
    final pinned = profile != null && profile.hasLocation;

    return Scaffold(
      appBar: AppBar(title: const Text('اپنا کھیت منتخب کریں')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            ImagePlaceholder(
              icon: Icons.location_on_outlined,
              label: pinned
                  ? profile.region?.urduName ?? 'میرا کھیت'
                  : 'ابھی مقام محفوظ نہیں',
              sublabel: pinned
                  ? '${profile.lat!.toStringAsFixed(4)}, '
                        '${profile.lng!.toStringAsFixed(4)}'
                  : null,
              height: 240,
            ),
            const SizedBox(height: Gap.l),
            PrimaryButton(
              label: 'میرا کھیت یہیں ہے',
              icon: Icons.my_location,
              onPressed: () => _useGps(context, ref),
            ),
            const SizedBox(height: Gap.s),
            Text(
              'use my GPS location',
              textAlign: TextAlign.center,
              style: muted,
            ),
            const SizedBox(height: Gap.m),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.s),
                  child: Text('یا', style: muted),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: Gap.m),
            OutlinedButton.icon(
              onPressed: () => _pickDistrict(context),
              icon: const Icon(Icons.list_alt),
              label: const Text('ضلع منتخب کریں · Pick district'),
            ),
          ],
        ),
      ),
    );
  }
}
