import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/sample_data.dart';
import '../../app/spacing.dart';
import '../../data/app_providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final location = ref.watch(locationProvider);
    final homeState = ref.watch(homeProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.refresh),
          tooltip: 'Refresh',
          onPressed: () => ref.read(homeProvider.notifier).refreshWeather(),
        ),
        title: InkWell(
          onTap: () => context.push('/districts'),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Gap.s,
              vertical: 4,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on_outlined, size: 18),
                const SizedBox(width: Gap.s),
                Text(location.selectedDistrict.urduName),
              ],
            ),
          ),
        ),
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
        child: switch (homeState.viewMode) {
          HomeViewMode.loading => const Center(
              child: Padding(
                padding: EdgeInsets.all(Gap.l),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: Gap.m),
                    Text('موسم کی معلومات لوڈ ہو رہی ہیں...'),
                  ],
                ),
              ),
            ),
          HomeViewMode.empty => Center(
              child: Padding(
                padding: const EdgeInsets.all(Gap.l),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, size: 56),
                    const SizedBox(height: Gap.m),
                    const Text('ابھی موسم کی معلومات دستیاب نہیں'),
                    const SizedBox(height: Gap.m),
                    PrimaryButton(
                      label: 'دوبارہ کوشش کریں',
                      icon: Icons.refresh,
                      onPressed: () =>
                          ref.read(homeProvider.notifier).refreshWeather(),
                    ),
                  ],
                ),
              ),
            ),
          HomeViewMode.error => Center(
              child: Padding(
                padding: const EdgeInsets.all(Gap.l),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 56,
                      color: theme.colorScheme.error,
                    ),
                    const SizedBox(height: Gap.m),
                    const Text('موسم حاصل کرنے میں خرابی'),
                    const SizedBox(height: Gap.m),
                    PrimaryButton(
                      label: 'دوبارہ کوشش کریں',
                      icon: Icons.refresh,
                      onPressed: () =>
                          ref.read(homeProvider.notifier).refreshWeather(),
                    ),
                  ],
                ),
              ),
            ),
          HomeViewMode.data => ListView(
              padding: const EdgeInsets.all(Gap.m),
              children: [
                LastUpdatedBanner(label: homeState.lastUpdatedLabel),
                const SizedBox(height: Gap.m),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.m),
                    child: Row(
                      children: [
                        Container(
                          width: 84,
                          height: 84,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.thunderstorm_outlined,
                            size: 48,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: Gap.m),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '34°',
                                style: theme.textTheme.displayMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '38° / 24°',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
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
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth > 600 ? 4 : 2;
                    const metrics = [
                      _MetricData('70%', 'بارش', Icons.water_drop_outlined),
                      _MetricData('62%', 'نمی', Icons.opacity),
                      _MetricData('22 km/h', 'ہوا', Icons.air),
                      _MetricData(
                        '4 mm',
                        'بارش کی مقدار',
                        Icons.umbrella_outlined,
                      ),
                    ];
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        crossAxisSpacing: Gap.s,
                        mainAxisSpacing: Gap.s,
                        mainAxisExtent: 84,
                      ),
                      itemCount: metrics.length,
                      itemBuilder: (context, i) => _MetricTile(
                        value: metrics[i].value,
                        label: metrics[i].label,
                        icon: metrics[i].icon,
                      ),
                    );
                  },
                ),
                const SizedBox(height: Gap.m),
                for (final advice in sampleTodayAdvices)
                  _AdviceCard(advice: advice),
                const SizedBox(height: Gap.s),
                OutlinedButton.icon(
                  onPressed: () => context.push('/forecast'),
                  icon: const Icon(Icons.calendar_view_week_outlined),
                  label: const Text('سات دن کا موسم · 7-day forecast'),
                ),
                const SizedBox(height: Gap.m),
                const AdvisorDisclaimer(),
              ],
            ),
        },
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }
}

class _MetricData {
  const _MetricData(this.value, this.label, this.icon);

  final String value;
  final String label;
  final IconData icon;
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.s),
        child: Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: Gap.s),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdviceCard extends StatelessWidget {
  const _AdviceCard({required this.advice});

  final WeatherAdvice advice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: Gap.s),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      advice.urduText,
                      textAlign: TextAlign.right,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: Gap.s),
                    Text(
                      advice.englishRule,
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 8,
              color: advice.severityColor,
            ),
          ],
        ),
      ),
    );
  }
}
