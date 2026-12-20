import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/entities/weather.dart';
import '../../domain/usecases/get_farming_advice.dart';
import '../catalog.dart';
import '../providers.dart';
import '../weather_provider.dart';
import '../widgets/ltr_text.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/weather_body.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Coming back to the app hours later should not show old weather.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.read(weatherProvider.notifier).refresh();
        setState(() {}); // The "last updated" age has changed too.
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref.read(weatherProvider.notifier).refresh();
    final message = switch (result) {
      RefreshResult.updated => null,
      RefreshResult.alreadyFresh => 'موسم پہلے ہی تازہ ہے · Already up to date',
      RefreshResult.failed => 'انٹرنیٹ دستیاب نہیں · Showing saved weather',
    };
    if (message == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final region = ref.watch(profileProvider).value?.region;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: InkWell(
          onTap: () => context.push('/districts'),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(Gap.s),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on_outlined, size: 18),
                const SizedBox(width: Gap.s),
                Flexible(
                  child: Text(
                    region?.urduName ?? 'میرا کھیت',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'تازہ کریں',
            onPressed: _refresh,
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'ترتیبات',
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ScreenBody(
        maxWidth: 960,
        child: WeatherBody(
          builder: (weather, now) {
            final today = weather.today(now)!;
            final current = weather.currentAt(now);
            return [
              _TodayCard(today: today, current: current),
              const SizedBox(height: Gap.m),
              _Metrics(today: today, current: current),
              const SizedBox(height: Gap.m),
              for (final advice in const GetFarmingAdvice()(today))
                _AdviceCard(advice: advice),
              const SizedBox(height: Gap.s),
              OutlinedButton.icon(
                onPressed: () => context.push('/forecast'),
                icon: const Icon(Icons.calendar_view_week_outlined),
                label: const Text('سات دن کا موسم · 7-day forecast'),
              ),
              const SizedBox(height: Gap.m),
              const AdvisorDisclaimer(),
            ];
          },
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 0),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.today, required this.current});

  final DailyWeather today;

  /// Null when the saved forecast is too old to say what it is like now. The
  /// day's high is shown then.
  final CurrentWeather? current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final condition = current?.condition ?? today.condition;
    final muted = theme.textTheme.titleMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.m),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LtrText(
                    '${(current?.tempC ?? today.highC).round()}°',
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  LtrText(
                    '${today.highC.round()}° / ${today.lowC.round()}°',
                    style: muted,
                  ),
                  Text(condition.urdu, style: muted),
                ],
              ),
            ),
            const SizedBox(width: Gap.m),
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                condition.icon,
                size: 48,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({required this.today, required this.current});

  final DailyWeather today;
  final CurrentWeather? current;

  @override
  Widget build(BuildContext context) {
    final humidity = current?.humidityPct;
    final tiles = [
      _MetricTile(
        value: '${today.rainChancePct}%',
        label: 'بارش کا امکان',
        icon: Icons.water_drop_outlined,
      ),
      _MetricTile(
        value: humidity == null ? '—' : '$humidity%',
        label: 'نمی',
        icon: Icons.opacity,
      ),
      _MetricTile(
        value: '${today.maxWindKmh.round()} km/h',
        label: 'ہوا',
        icon: Icons.air,
      ),
      _MetricTile(
        value: '${today.rainMm} mm',
        label: 'بارش کی مقدار',
        icon: Icons.umbrella_outlined,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) => GridView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: constraints.maxWidth > 600 ? 4 : 2,
          crossAxisSpacing: Gap.s,
          mainAxisSpacing: Gap.s,
          mainAxisExtent: MediaQuery.textScalerOf(context).scale(100),
        ),
        children: tiles,
      ),
    );
  }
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LtrText(
                    value,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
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

  final FarmingAdvice advice;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Gap.s),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 8, color: advice.color),
            const SizedBox(width: Gap.m),
            Icon(advice.icon, color: advice.color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(Gap.m),
                child: Text(
                  advice.urdu,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
