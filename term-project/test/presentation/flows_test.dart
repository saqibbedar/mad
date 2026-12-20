import 'package:crop_and_weather_advisor/domain/entities/crop_lifecycle.dart';
import 'package:crop_and_weather_advisor/domain/entities/crop.dart';
import 'package:crop_and_weather_advisor/domain/repositories/crops_repository.dart';
import 'package:crop_and_weather_advisor/domain/usecases/calculate_crop_progress.dart';
import 'package:crop_and_weather_advisor/domain/usecases/watch_crops.dart';
import 'package:crop_and_weather_advisor/app/di.dart';
import 'package:crop_and_weather_advisor/presentation/screens/add_crop_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/farm_location_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/home_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/my_crops_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// A database that fails until [working] is set.
class BrokenCrops implements CropsRepository {
  BrokenCrops(this._real);

  final CropsRepository _real;
  bool working = false;

  T _guard<T>(T Function() call) =>
      working ? call() : throw Exception('disk full');

  @override
  Stream<List<Crop>> watchAll() => _guard(_real.watchAll);
  @override
  Future<Map<String, CropLifecycle>> lifecycles() async =>
      _guard(_real.lifecycles);
  @override
  Future<void> add({
    required String cropType,
    required DateTime sowingDate,
  }) async =>
      _guard(() => _real.add(cropType: cropType, sowingDate: sowingDate));
  @override
  Future<void> remove(String id) async => _guard(() => _real.remove(id));
  @override
  Future<void> restore(String id) async => _guard(() => _real.restore(id));
  @override
  Future<void> updateSowingDate(String id, DateTime sowingDate) async =>
      _guard(() => _real.updateSowingDate(id, sowingDate));
}

BrokenCrops breakCrops() {
  final broken = BrokenCrops(crops);
  getIt
    ..unregister<CropsRepository>()
    ..unregister<WatchCrops>()
    ..registerSingleton<CropsRepository>(broken)
    ..registerSingleton(WatchCrops(broken, const CalculateCropProgress()));
  return broken;
}

void main() {
  setUp(() => setUpApp());

  group('first run', () {
    testWidgets('asks for the farm once, then opens Home', (tester) async {
      await pumpApp(tester);
      expect(find.byType(FarmLocationScreen), findsOneWidget);

      await tapText(tester, 'ضلع منتخب کریں · Pick district');
      await tapText(tester, 'چارسدہ');
      await tapText(tester, 'تصدیق کریں');
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('چارسدہ'), findsOneWidget);

      await pumpApp(tester); // restart
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('no screen opens before a farm is saved', (tester) async {
      final router = await pumpApp(tester);
      router.go('/crops');
      await tester.pumpAndSettle();
      expect(find.byType(FarmLocationScreen), findsOneWidget);
    });

    testWidgets('the layout is right-to-left', (tester) async {
      await pumpApp(tester);
      final context = tester.element(find.byType(FarmLocationScreen));
      expect(Directionality.of(context), TextDirection.rtl);
    });
  });

  group('crops', () {
    setUp(saveFarm);

    testWidgets('add needs a crop, then the new crop survives a restart', (
      tester,
    ) async {
      await pumpApp(tester);
      await tapText(tester, 'فصلیں');
      expect(find.textContaining('Tap + to add one'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      await tapText(tester, 'محفوظ کریں');
      expect(find.textContaining('Please select a crop'), findsOneWidget);

      await tapText(tester, 'چاول');
      await tapText(tester, 'محفوظ کریں');
      expect(find.byType(MyCropsScreen), findsOneWidget);
      expect(find.text('چاول'), findsOneWidget);

      await pumpApp(tester); // restart
      await tapText(tester, 'فصلیں');
      expect(find.text('چاول'), findsOneWidget);
    });

    testWidgets('swipe deletes and Undo brings it back', (tester) async {
      await tester.runAsync(
        () => crops.add(cropType: 'maize', sowingDate: DateTime.now()),
      );
      await pumpApp(tester);
      await tapText(tester, 'فصلیں');
      // End to start is left to right in a right-to-left layout.
      await tester.drag(find.text('مکئی'), const Offset(330, 0));
      await tester.pumpAndSettle();
      expect(find.text('مکئی'), findsNothing);
      expect(await tester.runAsync(() => crops.watchAll().first), isEmpty);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('مکئی'), findsOneWidget);
    });

    testWidgets('detail opens the tapped crop and deletes it', (tester) async {
      await tester.runAsync(
        () => crops.add(cropType: 'wheat', sowingDate: DateTime.now()),
      );
      await tester.runAsync(
        () => crops.add(cropType: 'cotton', sowingDate: DateTime.now()),
      );
      await pumpApp(tester);
      await tapText(tester, 'فصلیں');
      await tapText(tester, 'کپاس');
      expect(find.text('موجودہ مرحلہ: بوائی'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      await tapText(tester, 'Delete');
      expect(find.text('کپاس'), findsNothing);
      expect(find.text('گندم'), findsOneWidget);
    });

    testWidgets('a failed read shows Retry, which recovers', (tester) async {
      final broken = breakCrops();
      await pumpApp(tester);
      await tapText(tester, 'فصلیں');
      expect(find.textContaining('Could not load'), findsOneWidget);

      broken.working = true;
      await tapText(tester, 'دوبارہ کوشش کریں');
      expect(find.textContaining('Tap + to add one'), findsOneWidget);
    });

    testWidgets('a failed save says so and keeps the form open', (
      tester,
    ) async {
      breakCrops();
      final router = await pumpApp(tester);
      router.go('/crops/add');
      await tester.pumpAndSettle();
      await tapText(tester, 'گندم');
      await tapText(tester, 'محفوظ کریں');
      expect(find.textContaining('Could not save'), findsOneWidget);
      expect(find.byType(AddCropScreen), findsOneWidget);
    });
  });

  group('problems', () {
    setUp(saveFarm);

    testWidgets('a problem is logged against the chosen crop', (tester) async {
      await tester.runAsync(
        () => crops.add(cropType: 'wheat', sowingDate: DateTime.now()),
      );
      await tester.runAsync(
        () => crops.add(cropType: 'cotton', sowingDate: DateTime.now()),
      );
      await pumpApp(tester);
      await tapText(tester, 'کیمرہ');
      await tester.tap(find.byKey(const Key('camera_shutter_button')));
      await tester.pumpAndSettle();

      await tapText(tester, 'محفوظ کریں');
      expect(
        find.textContaining('Please select a problem category'),
        findsOneWidget,
      );
      await tapText(tester, 'دھبے');
      await tapText(tester, 'کپاس');
      await tapText(tester, 'محفوظ کریں');

      expect(find.textContaining('کپاس · '), findsOneWidget);
      expect(find.text('باقی ہے'), findsOneWidget);
      final logs = await tester.runAsync(() => problems.watchAll().first);
      expect(logs!.single.cropType, 'cotton');
    });

    testWidgets('search filters the log', (tester) async {
      await tester.runAsync(() => problems.add(category: 'pests'));
      await tester.runAsync(() => problems.add(category: 'spots'));
      await pumpApp(tester);
      await tapText(tester, 'ریکارڈ');
      await tester.enterText(find.byType(TextField), 'insects');
      await tester.pumpAndSettle();
      expect(find.text('کیڑے مکوڑے'), findsOneWidget);
      expect(find.text('دھبے'), findsNothing);
    });
  });

  group('settings', () {
    setUp(saveFarm);

    Future<void> openSettings(WidgetTester tester) async {
      await pumpApp(tester);
      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();
    }

    for (final button in ['فون نمبر سے محفوظ کریں', 'گوگل سے محفوظ کریں']) {
      testWidgets('Cancel closes the dialog cleanly: $button', (tester) async {
        await openSettings(tester);
        await tapText(tester, button);
        await tester.showKeyboard(find.byType(TextFormField));
        await tapText(tester, 'Cancel');
        expect(tester.takeException(), isNull);
        expect(find.byType(AlertDialog), findsNothing);
      });
    }

    testWidgets('a wrong phone number is refused, a correct one accepted', (
      tester,
    ) async {
      await openSettings(tester);
      await tapText(tester, 'فون نمبر سے محفوظ کریں');
      final field = find.byType(TextFormField);

      for (final wrong in ['', '0300123456', '04001234567']) {
        await tester.enterText(field, wrong);
        await tapText(tester, 'Link');
        expect(find.textContaining('11 ہندسوں'), findsOneWidget);
      }

      // Letters, dashes and a twelfth digit cannot be typed at all.
      await tester.enterText(field, '');
      await tester.enterText(field, '0300-1234567x89');
      expect(find.text('03001234567'), findsOneWidget);
      await tapText(tester, 'Link');
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('a wrong email is refused, a correct one accepted', (
      tester,
    ) async {
      await openSettings(tester);
      await tapText(tester, 'گوگل سے محفوظ کریں');
      final field = find.byType(TextFormField);
      await tester.enterText(field, 'farmer@example');
      await tapText(tester, 'Link');
      expect(find.textContaining('درست ای میل'), findsOneWidget);

      await tester.enterText(field, 'farmer@example.com');
      await tapText(tester, 'Link');
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('changing the farm returns to Settings', (tester) async {
      await openSettings(tester);
      await tapText(tester, 'تبدیل کریں');
      await tapText(tester, 'ضلع منتخب کریں · Pick district');
      await tapText(tester, 'مردان');
      await tapText(tester, 'تصدیق کریں');
      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(find.text('مردان'), findsOneWidget);
    });

    testWidgets('dark theme survives a restart', (tester) async {
      await openSettings(tester);
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      await tapText(tester, 'ڈارک تھیم');
      await pumpApp(tester);
      final context = tester.element(find.byType(HomeScreen));
      expect(Theme.of(context).brightness, Brightness.dark);
    });

    testWidgets('sync never claims success without a cloud', (tester) async {
      await tester.runAsync(() => problems.add(category: 'pests'));
      await openSettings(tester);
      expect(find.text('1 باقی · 0 محفوظ'), findsOneWidget);
      await tapText(tester, 'ابھی سنک کریں');
      expect(find.textContaining('Not connected yet'), findsOneWidget);
      expect(find.text('1 باقی · 0 محفوظ'), findsOneWidget);
    });
  });
}
