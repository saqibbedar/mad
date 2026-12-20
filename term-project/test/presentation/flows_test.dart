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
import 'package:crop_and_weather_advisor/presentation/widgets/sowing_date_picker.dart';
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
    String? cropName,
  }) async => _guard(
    () => _real.add(
      cropType: cropType,
      sowingDate: sowingDate,
      cropName: cropName,
    ),
  );
  @override
  Future<void> rename(String id, String cropName) async =>
      _guard(() => _real.rename(id, cropName));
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
      await pickPlace(tester, 'چارسدہ');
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

    testWidgets('an "other" crop can be named, and renamed later', (
      tester,
    ) async {
      final router = await pumpApp(tester);
      router.go('/crops/add');
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsNothing);
      await tapText(tester, 'دیگر');
      await tester.enterText(find.byType(TextField), ' آلو ');
      await tester.pumpAndSettle();
      await tapText(tester, 'محفوظ کریں');
      expect(find.text('آلو'), findsOneWidget);

      await tapText(tester, 'آلو');
      await tapText(tester, 'فصل کا نام لکھیں · Edit name');
      await tapText(tester, 'Cancel');
      expect(find.text('آلو'), findsOneWidget);

      await tapText(tester, 'فصل کا نام لکھیں · Edit name');
      await tester.enterText(find.byType(TextField), 'پیاز');
      await tapText(tester, 'Save');
      expect(find.text('پیاز'), findsOneWidget);
      expect(find.text('آلو'), findsNothing);
    });

    testWidgets('a name typed for "other" is not given to another crop', (
      tester,
    ) async {
      final router = await pumpApp(tester);
      router.go('/crops/add');
      await tester.pumpAndSettle();
      await tapText(tester, 'دیگر');
      await tester.enterText(find.byType(TextField), 'آلو');
      await tapText(tester, 'گندم');
      await tapText(tester, 'محفوظ کریں');
      final saved = await tester.runAsync(() => crops.watchAll().first);
      expect((saved!.single.cropType, saved.single.cropName), ('wheat', null));
    });

    testWidgets('the calendar offers one year back, also for an older crop', (
      tester,
    ) async {
      final today = DateUtils.dateOnly(DateTime.now());
      await tester.runAsync(
        () => crops.add(
          cropType: 'wheat',
          sowingDate: DateTime(today.year - 3, 5),
        ),
      );
      await pumpApp(tester);
      await tapText(tester, 'فصلیں');
      await tapText(tester, 'گندم');
      await tapText(tester, 'بوائی کی تاریخ بدلیں · Edit date');
      final dialog = tester.widget<DatePickerDialog>(
        find.byType(DatePickerDialog),
      );
      expect(dialog.firstDate, earliestSowingDate(today));
      expect(dialog.initialDate, dialog.firstDate);
      expect(dialog.lastDate, today);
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
      await takePhoto(tester);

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

    testWidgets('a problem keeps the name of the crop, and is found by it', (
      tester,
    ) async {
      await tester.runAsync(
        () => crops.add(
          cropType: 'other',
          cropName: 'آلو',
          sowingDate: DateTime.now(),
        ),
      );
      await tester.runAsync(() => problems.add(category: 'pests'));
      await pumpApp(tester);
      await takePhoto(tester);
      await tapText(tester, 'دھبے');
      await tapText(tester, 'محفوظ کریں');
      expect(find.textContaining('آلو · '), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'آلو');
      await tester.pumpAndSettle();
      expect(find.text('دھبے'), findsOneWidget);
      expect(find.text('کیڑے مکوڑے'), findsNothing);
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

    testWidgets('changing the farm returns to Settings', (tester) async {
      await openSettings(tester);
      await tapText(tester, 'تبدیل کریں');
      await tapText(tester, 'ضلع منتخب کریں · Pick district');
      await pickPlace(tester, 'مردان');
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
  });
}
