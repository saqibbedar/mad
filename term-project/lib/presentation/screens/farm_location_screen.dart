import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class FarmLocationScreen extends ConsumerWidget {
  const FarmLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final location = ref.watch(locationProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('اپنا کھیت منتخب کریں'),
      ),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            ImagePlaceholder(
              icon: Icons.location_on_outlined,
              label: location.isPinned
                  ? '${location.selectedDistrict.urduName} (${location.selectedDistrict.englishName})'
                  : 'map preview',
              sublabel: location.isPinned
                  ? '${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}'
                  : 'lat / lng appear here once pinned',
              height: 240,
            ),
            const SizedBox(height: Gap.l),
            PrimaryButton(
              label: 'میرا کھیت یہیں ہے',
              icon: Icons.my_location,
              onPressed: () {
                ref.read(locationProvider.notifier).pinGpsMock();
                context.go('/');
              },
            ),
            const SizedBox(height: Gap.s),
            Text(
              'use my GPS location',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: Gap.m),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.s),
                  child: Text(
                    'یا',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: Gap.m),
            OutlinedButton.icon(
              onPressed: () => context.push('/districts'),
              icon: const Icon(Icons.list_alt),
              label: const Text('ضلع منتخب کریں · Pick district instead'),
            ),
          ],
        ),
      ),
    );
  }
}
