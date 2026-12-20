import 'package:crop_and_weather_advisor/presentation/screens/forecast_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'helpers.dart';

void main() {
  Future<void> start(
    WidgetTester tester,
    http.Client client, {
    String? cached,
    Duration age = Duration.zero,
  }) async {
    await tester.runAsync(() async {
      await setUpApp(client: client);
      await saveFarm();
      if (cached != null) await cacheForecast(cached, age);
    });
    await pumpApp(tester);
  }

  testWidgets('shows live weather and the advice that follows from it', (
    tester,
  ) async {
    await start(tester, online());
    expect(find.text('31°'), findsOneWidget);
    expect(find.text('38° / 24°'), findsOneWidget);
    expect(find.text('70%'), findsOneWidget);
    expect(find.textContaining('آبپاشی روک دیں'), findsOneWidget);
    expect(find.text('آخری اپ ڈیٹ: ابھی'), findsOneWidget);
  });

  testWidgets('offline with a saved forecast still shows it, with its age', (
    tester,
  ) async {
    await start(
      tester,
      offline(),
      cached: forecastJson(),
      age: const Duration(hours: 4),
    );
    expect(find.text('31°'), findsOneWidget);
    expect(find.text('آخری اپ ڈیٹ: 4 گھنٹے پہلے'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.textContaining('Showing saved weather'), findsOneWidget);
    expect(find.text('31°'), findsOneWidget);
  });

  testWidgets('a day-old forecast shows no "current" values', (tester) async {
    await start(
      tester,
      offline(),
      cached: forecastJson(
        from: DateTime.now().subtract(const Duration(days: 1)),
      ),
      age: const Duration(days: 1),
    );
    expect(find.text('31°'), findsNothing);
    expect(find.text('38°'), findsOneWidget); // today's high
    expect(find.text('—'), findsOneWidget); // humidity
  });

  testWidgets('an old forecast is replaced by itself when online', (
    tester,
  ) async {
    await start(
      tester,
      online(forecastJson(now: 12)),
      cached: forecastJson(now: 31),
      age: const Duration(hours: 4),
    );
    expect(find.text('12°'), findsOneWidget);
    expect(find.text('31°'), findsNothing);
  });

  testWidgets('a fresh forecast is not downloaded again', (tester) async {
    var calls = 0;
    final client = MockClient((_) async {
      calls++;
      return http.Response(forecastJson(), 200);
    });
    await start(
      tester,
      client,
      cached: forecastJson(),
      age: const Duration(hours: 2),
    );
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.textContaining('Already up to date'), findsOneWidget);
    expect(calls, 0);
  });

  testWidgets('offline with nothing saved offers a retry that recovers', (
    tester,
  ) async {
    var connected = false;
    await start(
      tester,
      MockClient(
        (_) async => connected
            ? http.Response(forecastJson(), 200)
            : throw http.ClientException('no network'),
      ),
    );
    expect(find.text('موسم دستیاب نہیں'), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);

    connected = true;
    await tapText(tester, 'دوبارہ کوشش کریں');
    expect(find.text('31°'), findsOneWidget);
  });

  testWidgets('moving the farm loads the weather of the new place', (
    tester,
  ) async {
    await start(
      tester,
      MockClient(
        (request) async => http.Response(
          // Swabi first, then Peshawar.
          forecastJson(
            now: request.url.queryParameters['latitude'] == '34.0151' ? 7 : 31,
          ),
          200,
        ),
      ),
    );
    await tapText(tester, 'صوابی');
    await tapText(tester, 'پشاور');
    await tapText(tester, 'تصدیق کریں');
    expect(find.text('7°'), findsOneWidget);
  });

  testWidgets('the forecast screen lists seven days', (tester) async {
    await start(tester, online());
    await tapText(tester, 'سات دن کا موسم · 7-day forecast');
    tester.view.physicalSize = const Size(360, 1600); // All days at once.
    await tester.pumpAndSettle();
    expect(find.text('آج'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ForecastScreen),
        matching: find.text('38° / 24°', skipOffstage: false),
      ),
      findsNWidgets(7),
    );
  });

  testWidgets('a problem keeps the weather of the day it was logged', (
    tester,
  ) async {
    await start(tester, online());
    await tapText(tester, 'کیمرہ');
    await tester.tap(find.byKey(const Key('camera_shutter_button')));
    await tester.pumpAndSettle();
    await tapText(tester, 'دھبے');
    await tapText(tester, 'محفوظ کریں');
    await tapText(tester, 'دھبے');
    expect(find.text('31°'), findsOneWidget);
    expect(find.text('62%'), findsOneWidget);
    expect(find.text('22 km/h'), findsOneWidget);
  });
}
