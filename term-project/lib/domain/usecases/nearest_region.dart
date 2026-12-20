import 'dart:math';

import '../entities/region.dart';

const _kmPerDegree = 111.2;

/// Further away than this, a name would mislead more than it helps.
const _maxKm = 100;

/// The bundled place closest to a GPS position, or null when none is near.
Region? nearestRegion(
  Iterable<Region> regions, {
  required double lat,
  required double lng,
}) {
  Region? nearest;
  var best = double.infinity;
  for (final region in regions) {
    final north = region.lat - lat;
    // Degrees of longitude get narrower away from the equator.
    final east = (region.lng - lng) * cos(lat * pi / 180);
    final km = _kmPerDegree * sqrt(north * north + east * east);
    if (km < best) {
      best = km;
      nearest = region;
    }
  }
  return best <= _maxKm ? nearest : null;
}
