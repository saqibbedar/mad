import 'dart:async';
import 'dart:convert';

import 'package:crop_and_weather_advisor/app/di.dart';
import 'package:crop_and_weather_advisor/app/router.dart';
import 'package:crop_and_weather_advisor/data/local/app_database.dart';
import 'package:crop_and_weather_advisor/data/repositories/cloud_sync_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/crops_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/problems_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/profile_repository.dart';
import 'package:crop_and_weather_advisor/domain/repositories/sync_repository.dart';
import 'package:crop_and_weather_advisor/domain/services/auth_service.dart';
import 'package:crop_and_weather_advisor/domain/services/location_service.dart';
import 'package:crop_and_weather_advisor/domain/services/network_monitor.dart';
import 'package:crop_and_weather_advisor/domain/services/phone_dialler.dart';
import 'package:crop_and_weather_advisor/domain/services/photo_store.dart';
import 'package:crop_and_weather_advisor/domain/services/reminder_service.dart';
import 'package:crop_and_weather_advisor/main.dart';
import 'package:crop_and_weather_advisor/presentation/camera/field_camera.dart';
import 'package:crop_and_weather_advisor/presentation/widgets/app_card.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../fakes.dart';

export '../fakes.dart';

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

class FakeLocation implements LocationService {
  LocationFailureReason? failure;
  final opened = <LocationFailureReason>[];

  /// When set, the answer comes only once this completes.
  Completer<void>? searching;

  @override
  Future<({double lat, double lng})> current() async {
    await searching?.future;
    if (failure case final reason?) throw LocationFailure(reason);
    return (lat: 33.5, lng: 71.25);
  }

  @override
  Future<void> openSettings(LocationFailureReason reason) async =>
      opened.add(reason);
}

class FakeCamera implements FieldCamera {
  CameraFailure? failure;
  bool isOpen = false;
  int timesOpened = 0;

  @override
  Future<void> open() async {
    timesOpened++;
    if (failure case final f?) throw f;
    isOpen = true;
  }

  @override
  Widget preview() => const ColoredBox(
    color: Colors.grey,
    child: SizedBox(width: 240, height: 320),
  );

  @override
  Future<String> takePhoto() async => '/tmp/camera.jpg';

  @override
  Future<void> close() async => isOpen = false;
}

class FakePhotos implements PhotoStore {
  final files = <String>{};

  @override
  Future<String> save(String sourcePath) async {
    files.add('/photos/1.jpg');
    return '/photos/1.jpg';
  }

  @override
  Future<void> delete(String path) async => files.remove(path);

  @override
  Future<void> deleteAll() async => files.clear();
}

class FakeReminders implements ReminderService {
  bool allowed = true;
  int timesAsked = 0;
  List<Reminder> scheduled = [];

  @override
  Future<bool> requestPermission() async {
    timesAsked++;
    return allowed;
  }

  @override
  Future<void> replaceAll(List<Reminder> reminders) async =>
      scheduled = reminders;
}

class FakeDialler implements PhoneDialler {
  bool works = true;
  final numbers = <String>[];

  @override
  Future<bool> open(String number) async {
    numbers.add(number);
    return works;
  }
}

late FakeLocation location;
late FakeCamera camera;
late FakePhotos photos;
late FakeReminders reminders;
late FakeDialler dialler;
late FakeAuth auth;
late FakeCloud cloud;
late FakeNetwork network;

/// A fresh in-memory database, with a fake network and fake phone hardware
/// behind the real repositories.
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
  getIt
    ..allowReassignment = true
    ..registerSingleton<AuthService>(auth = FakeAuth())
    ..registerSingleton<NetworkMonitor>(network = FakeNetwork())
    ..registerSingleton<SyncRepository>(
      CloudSyncRepository(getIt(), cloud = FakeCloud()),
    )
    ..registerSingleton<LocationService>(location = FakeLocation())
    ..registerSingleton<PhotoStore>(photos = FakePhotos())
    ..registerSingleton<ReminderService>(reminders = FakeReminders())
    ..registerSingleton<PhoneDialler>(dialler = FakeDialler())
    ..registerFactory<FieldCamera>(() => camera);
  camera = FakeCamera();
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

/// Finds [name] in the long list of places and selects it.
Future<void> pickPlace(WidgetTester tester, String name) async {
  await tester.enterText(find.byType(TextField), name);
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(AppCard, name));
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) async {
  if (find.text(text).evaluate().isEmpty) {
    // Further down a list, so not built yet.
    await tester.scrollUntilVisible(
      find.text(text),
      200,
      scrollable: find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first,
    );
  }
  final finder = find.text(text).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// From any tab: takes a photo and waits for the tag screen.
Future<void> takePhoto(WidgetTester tester) async {
  await tapText(tester, 'کیمرہ');
  await tester.tap(find.byKey(const Key('camera_shutter_button')));
  await tester.pumpAndSettle();
}
