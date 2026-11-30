import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/primary_button.dart';
import '../widgets/shared_components.dart';

class FarmLocationScreen extends StatelessWidget {
  const FarmLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('اپنا کھیت منتخب کریں'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const ImagePlaceholder(
              icon: Icons.location_on_outlined,
              label: 'map preview',
              sublabel: 'lat / lng appear here once pinned',
              height: 240,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'میرا کھیت یہیں ہے',
              icon: Icons.my_location,
              onPressed: () => context.go('/'),
            ),
            const SizedBox(height: 8),
            Text(
              'use my GPS location',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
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
            const SizedBox(height: 16),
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
