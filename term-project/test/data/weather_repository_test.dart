import 'dart:async';
import 'dart:io';

import 'package:crop_and_weather_advisor/data/local/app_database.dart';
import 'package:crop_and_weather_advisor/data/remote/open_meteo_api.dart';
import 'package:crop_and_weather_advisor/data/remote/weather_mapper.dart';
import 'package:crop_and_weather_advisor/data/repositories/cached_weather_repository.dart';
import 'package:crop_and_weather_advisor/domain/entities/weather.dart';
import 'package:crop_and_weather_advisor/domain/repositories/weather_repository.dart';
import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  // A real answer for Mardan, saved on 20 December 2026.
  final real = File('test/fixtures/open_meteo.json').readAsStringSync();
  final fetchedAt = DateTime(2026, 12, 20, 19, 15);

  group('parsing', () {
    test('reads a real answer', () {
      final w = parseWeather(real, fetchedAt);
      expect(w.current.tempC, 9.1);
      expect(w.current.humidityPct, 91);
      expect(w.days, hasLength(7));
      final today = w.today(fetchedAt)!;
      expect(today.highC, 11.7);
      expect(today.rainChancePct, 98);
      expect(today.condition, WeatherCondition.rain);
    });

    test('a day with a missing value is left out', () {
      final w = parseWeather(real.replaceFirst('16.6', 'null'), fetchedAt);
      expect(w.days, hasLength(6));
      expect(w.days.any((d) => d.date.day == 21), isFalse);
    });

    test('anything else is a FormatException', () {
      for (final bad in ['', '[]', '{}', '<html>', '{"current": 1}']) {
        expect(
          () => parseWeather(bad, fetchedAt),
          throwsFormatException,
          reason: bad,
        );
      }
    });
  });

  group('age', () {
    final w = parseWeather(real, fetchedAt);
    DateTime after(Duration d) => fetchedAt.add(d);

    test('is fresh for 3 hours', () {
      expect(w.isFresh(after(const Duration(hours: 2, minutes: 59))), isTrue);
      expect(w.isFresh(after(const Duration(hours: 3))), isFalse);
    });

    test('is not fresh when the clock was set back', () {
      expect(w.isFresh(after(const Duration(minutes: -5))), isFalse);
    });

    test('drops days that are over, and "current" after 6 hours', () {
      final tomorrow = after(const Duration(days: 1));
      expect(w.daysFrom(tomorrow), hasLength(6));
      expect(w.today(tomorrow)!.highC, 16.6);
      expect(w.currentAt(tomorrow), isNull);
    });

    test('has no today once the week is over', () {
      expect(w.today(after(const Duration(days: 7))), isNull);
    });
  });

  group('cache', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
    tearDown(() => db.close());

    CachedWeatherRepository repo(MockClientHandler handler) =>
        CachedWeatherRepository(
          db,
          OpenMeteoApi(MockClient(handler)),
          now: () => fetchedAt,
        );

    test('a fetched forecast is saved for that place only', () async {
      late Uri asked;
      final r = repo((request) async {
        asked = request.url;
        return http.Response(real, 200);
      });
      await r.fetch(lat: 34.1986, lng: 72.0404);
      expect(asked.queryParameters['latitude'], '34.1986');

      final saved = await r.cached(lat: 34.1986, lng: 72.0404);
      expect(saved!.current.tempC, 9.1);
      expect(saved.fetchedAt, fetchedAt);
      expect(await r.cached(lat: 30, lng: 70), isNull);
    });

    test('failures throw and leave the saved forecast alone', () async {
      await repo((_) async => http.Response(real, 200)).fetch(lat: 1, lng: 2);

      for (final handler in <MockClientHandler>[
        (_) async => http.Response('busy', 503),
        (_) async => http.Response('<html>login</html>', 200),
        (_) async => throw http.ClientException('no network'),
      ]) {
        final r = repo(handler);
        await expectLater(
          r.fetch(lat: 1, lng: 2),
          throwsA(isA<WeatherUnavailable>()),
        );
        expect((await r.cached(lat: 1, lng: 2))!.current.tempC, 9.1);
      }
    });
  });

  test('gives up after 8 seconds', () {
    fakeAsync((async) {
      Object? error;
      OpenMeteoApi(MockClient((_) => Completer<http.Response>().future))
          .forecast(lat: 1, lng: 2)
          .then<void>((_) {}, onError: (Object e) => error = e);
      async.elapse(const Duration(seconds: 7));
      expect(error, isNull);
      async.elapse(const Duration(seconds: 1));
      expect(error, isA<WeatherUnavailable>());
    });
  });
}
