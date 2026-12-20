import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../domain/entities/weather.dart';
import '../catalog.dart';
import '../weather_provider.dart';
import 'shared_components.dart';

/// Loading, offline and data states shared by Home and the 7-day forecast.
class WeatherBody extends ConsumerWidget {
  const WeatherBody({super.key, required this.builder});

  /// Builds the content below the "last updated" strip.
  final List<Widget> Function(Weather weather, DateTime now) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void retry() => ref.invalidate(weatherProvider);
    return ref
        .watch(weatherProvider)
        .when(
          skipLoadingOnRefresh: false,
          loading: () => const _Skeleton(),
          error: (_, _) => _Offline(onRetry: retry),
          data: (view) {
            final now = DateTime.now();
            // The app stayed open until the saved forecast ran out.
            if (view.weather.today(now) == null) {
              return _Offline(onRetry: retry);
            }
            final age = formatAge(view.weather.fetchedAt, now);
            return ListView(
              padding: const EdgeInsets.all(Gap.m),
              children: [
                LastUpdatedBanner(label: 'آخری اپ ڈیٹ: $age'),
                SizedBox(
                  height: Gap.m,
                  child: view.refreshing
                      ? const Center(child: LinearProgressIndicator())
                      : null,
                ),
                ...builder(view.weather, now),
              ],
            );
          },
        );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Semantics(
      label: 'موسم لوڈ ہو رہا ہے',
      child: ListView(
        padding: const EdgeInsets.all(Gap.m),
        children: [
          for (final height in const [36.0, 116.0, 92.0, 92.0, 80.0])
            Container(
              height: height,
              margin: const EdgeInsets.only(bottom: Gap.m),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
        ],
      ),
    );
  }
}

class _Offline extends StatelessWidget {
  const _Offline({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Gap.l),
        child: Column(
          children: [
            const Icon(Icons.cloud_off, size: 56),
            const SizedBox(height: Gap.m),
            Text(
              'موسم دستیاب نہیں',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: Gap.s),
            Text(
              'انٹرنیٹ چیک کریں · Check your connection',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: Gap.m),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('دوبارہ کوشش کریں'),
            ),
          ],
        ),
      ),
    );
  }
}
