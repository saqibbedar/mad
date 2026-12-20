import 'package:crop_and_weather_advisor/data/local/seed_regions.dart';
import 'package:crop_and_weather_advisor/domain/entities/region.dart';
import 'package:crop_and_weather_advisor/domain/usecases/nearest_region.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  String? nameAt(double lat, double lng) =>
      nearestRegion(seedRegions, lat: lat, lng: lng)?.id;

  test('names well-known positions in every province', () {
    expect(nameAt(31.5925, 74.3095), 'lahore'); // Badshahi Mosque
    expect(nameAt(24.8138, 67.0300), 'karachi'); // Clifton
    expect(nameAt(34.0151, 71.5249), 'peshawar');
    expect(nameAt(30.1798, 66.9750), 'quetta');
    expect(nameAt(33.7295, 73.0372), 'islamabad'); // Faisal Mosque
    expect(nameAt(34.3700, 73.4711), 'muzaffarabad');
    expect(nameAt(35.9208, 74.3089), 'gilgit');
  });

  test('a position far from every place gets no name', () {
    expect(nameAt(51.5, 0), isNull);
    expect(nearestRegion(const [], lat: 31, lng: 74), isNull);
  });

  test('the bundled list covers Pakistan without duplicates', () {
    expect(seedRegions.map((r) => r.id).toSet(), hasLength(seedRegions.length));
    expect(seedRegions.map((r) => r.province).toSet(), Province.values.toSet());
    for (final r in seedRegions) {
      expect(r.lat, inInclusiveRange(23.5, 37.1), reason: r.id);
      expect(r.lng, inInclusiveRange(60.8, 77.9), reason: r.id);
    }
  });
}
