import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/di.dart';
import '../domain/entities/weather.dart';
import '../domain/repositories/weather_repository.dart';
import 'providers.dart';

final weatherRepositoryProvider = Provider<WeatherRepository>((_) => getIt());

/// What Home and Forecast show.
class WeatherView {
  const WeatherView(this.weather, {this.refreshing = false});

  final Weather weather;

  /// A newer forecast is being fetched while this one stays on screen.
  final bool refreshing;
}

enum RefreshResult { updated, alreadyFresh, failed }

/// Shows the saved forecast at once and replaces it when a newer one arrives.
/// It is an error only when there is no network and nothing useful is saved.
class WeatherNotifier extends AsyncNotifier<WeatherView> {
  ({double lat, double lng})? _farm;

  @override
  Future<WeatherView> build() async {
    _farm = null;
    final farm = await ref.watch(
      profileProvider.selectAsync((p) => (lat: p.lat, lng: p.lng)),
    );
    final (:lat, :lng) = farm;
    if (lat == null || lng == null) {
      throw const WeatherUnavailable('no farm location');
    }
    _farm = (lat: lat, lng: lng);

    final repository = ref.read(weatherRepositoryProvider);
    final now = DateTime.now();
    final saved = await repository.cached(lat: lat, lng: lng);
    if (saved == null || saved.today(now) == null) {
      return WeatherView(await repository.fetch(lat: lat, lng: lng));
    }
    if (!saved.isFresh(now)) unawaited(Future(refresh));
    return WeatherView(saved);
  }

  /// Fetches a new forecast, unless the saved one is less than 3 hours old.
  Future<RefreshResult> refresh() async {
    if (state.isLoading) return RefreshResult.updated; // Already on its way.
    final farm = _farm;
    final shown = state.value;
    if (farm == null || shown == null) {
      ref.invalidateSelf();
      return RefreshResult.updated;
    }
    if (shown.refreshing) return RefreshResult.updated;
    if (shown.weather.isFresh(DateTime.now())) {
      return RefreshResult.alreadyFresh;
    }

    state = AsyncData(WeatherView(shown.weather, refreshing: true));
    Weather? newer;
    try {
      newer = await ref
          .read(weatherRepositoryProvider)
          .fetch(lat: farm.lat, lng: farm.lng);
    } on Exception catch (e) {
      debugPrint('Weather refresh failed: $e');
    }
    // The farm may have moved in the meantime; that forecast is not for here.
    if (ref.mounted && _farm == farm) {
      state = AsyncData(WeatherView(newer ?? shown.weather));
    }
    return newer == null ? RefreshResult.failed : RefreshResult.updated;
  }
}

final weatherProvider = AsyncNotifierProvider<WeatherNotifier, WeatherView>(
  WeatherNotifier.new,
);
