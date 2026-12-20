import 'dart:convert';

import 'package:crop_and_weather_advisor/app/di.dart';
import 'package:crop_and_weather_advisor/app/router.dart';
import 'package:crop_and_weather_advisor/data/local/app_database.dart';
import 'package:crop_and_weather_advisor/domain/repositories/crops_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/problems_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/profile_repository.dart';
import 'package:crop_and_weather_advisor/main.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

CropsRepository get crops => getIt();
ProblemsRepository get problems => getIt();
ProfileRepository get profile => getIt();

/// An Open-Meteo answer for seven days from [from], today by default.
String forecastJson({
  DateTime? from,
  double now = 31,
  double high = 38,
  int rainChance = 70,
  double wind = 22,
}) {
  final start = from ?? DateTime.now();
  List<T> week<T>(T value) => List.filled(7, value);
  return jsonEncode({
    'current': {
      'temperature_2m': now,
      'relative_humidity_2m': 62,
      'wind_speed_10m': 9,
      'weather_code': 3,
    },
    'daily': {
      'time': [
        for (var i = 0; i < 7; i++)
          DateTime(
            start.year,
            start.month,
            start.day + i,
          ).toIso8601String().substring(0, 10),
      ],
      'weather_code': week(61),
      'temperature_2m_max': week(high),
      'temperature_2m_min': week(24),
      'precipitation_sum': week(4.2),
      'precipitation_probability_max': week(rainChance),
      'wind_speed_10m_max': week(wind),
    },
  });
}

http.Client online([String? body]) =>
    MockClient((_) async => http.Response(body ?? forecastJson(), 200));

http.Client offline() =>
    MockClient((_) async => throw http.ClientException('no network'));

/// Puts a forecast in the cache, as if it was fetched [age] ago.
Future<void> cacheForecast(String body, Duration age) async {
  final farm = await profile.get();
  final db = getIt<AppDatabase>();
  await db
      .into(db.weatherCache)
      .insert(
        WeatherCacheCompanion.insert(
          lat: farm.lat!,
          lng: farm.lng!,
          payloadJson: body,
          lastUpdated: DateTime.now().subtract(age),
        ),
      );
}

/// A fresh in-memory database and a fake network behind the real repositories.
Future<void> setUpApp({http.Client? client}) async {
  await getIt.reset();
  configureDependencies(
    httpClient: client ?? online(),
    database: AppDatabase.forTesting(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    ),
  );
}

Future<void> saveFarm() async {
  final regions = await profile.regions();
  await profile.saveRegion(regions.firstWhere((r) => r.id == 'swabi'));
}

/// Starts the app as a user would, from the splash screen.
Future<GoRouter> pumpApp(WidgetTester tester, {double width = 360}) async {
  tester.view
    ..physicalSize = Size(width, 800)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      retry: (_, _) => null,
      child: const CropAdvisorApp(),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(tester.element(find.byType(CropAdvisorApp)))
      .read(routerProvider);
}

Future<void> tapText(WidgetTester tester, String text) async {
  final finder = find.text(text).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
