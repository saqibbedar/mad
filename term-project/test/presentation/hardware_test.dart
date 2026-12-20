import 'dart:async';

import 'package:crop_and_weather_advisor/domain/services/location_service.dart';
import 'package:crop_and_weather_advisor/presentation/camera/field_camera.dart';
import 'package:crop_and_weather_advisor/presentation/screens/camera_capture_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/district_picker_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/home_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/tag_problem_screen.dart';
import 'package:crop_and_weather_advisor/presentation/widgets/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  setUp(() => setUpApp());

  group('GPS', () {
    testWidgets('one tap saves where the phone is', (tester) async {
      await pumpApp(tester);
      await tapText(tester, 'میرا کھیت یہیں ہے');
      expect(find.byType(HomeScreen), findsOneWidget);
      final saved = await tester.runAsync(profile.get);
      expect((saved!.lat, saved.lng), (33.5, 71.25));
      // Named after the nearest town, on Home and in the message.
      expect(find.text('لاچی'), findsOneWidget);
      expect(find.text('مقام محفوظ ہو گیا: لاچی'), findsOneWidget);
    });

    testWidgets('confirming the named place keeps the exact position', (
      tester,
    ) async {
      await tester.runAsync(
        () => profile.saveGpsLocation(lat: 33.5, lng: 71.25),
      );
      await pumpApp(tester);
      await tapText(tester, 'لاچی');
      await tapText(tester, 'تصدیق کریں');
      expect(find.byType(HomeScreen), findsOneWidget);
      final saved = await tester.runAsync(profile.get);
      expect((saved!.lat, saved.lng), (33.5, 71.25));
    });

    testWidgets('places can be narrowed to one province', (tester) async {
      await pumpApp(tester);
      await tapText(tester, 'ضلع منتخب کریں · Pick district');
      await tester.enterText(find.byType(TextField), 'arif wala');
      await tester.pumpAndSettle();
      expect(find.text('عارف والا'), findsOneWidget);
      final sindh = find.widgetWithText(ChoiceChip, 'سندھ');
      await tester.ensureVisible(sindh);
      await tester.tap(sindh);
      await tester.pumpAndSettle();
      expect(find.text('عارف والا'), findsNothing);
      await pickPlace(tester, 'سکھر');
      await tapText(tester, 'تصدیق کریں');
      expect(find.text('سکھر'), findsOneWidget);
    });

    const useGps = 'جی پی ایس سے مقام لیں';

    bool provinceIsSelected(WidgetTester tester, String name) => tester
        .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, name))
        .selected;

    testWidgets('the list opens at the saved province and place', (
      tester,
    ) async {
      await tester.runAsync(
        () => profile.saveGpsLocation(lat: 35.92, lng: 74.31),
      );
      await pumpApp(tester);
      await tapText(tester, 'گلگت');
      expect(provinceIsSelected(tester, 'گلگت بلتستان'), isTrue);
      // The last chip was brought on screen.
      final chip = find.widgetWithText(ChoiceChip, 'گلگت بلتستان');
      expect(
        tester.getRect(chip).overlaps(const Rect.fromLTWH(0, 0, 360, 800)),
        isTrue,
      );
      // The first place, below the GPS card.
      final first = tester
          .widgetList<AppCard>(find.byType(AppCard))
          .elementAt(1);
      expect(first.title, 'گلگت');
      expect((first.trailing! as Icon).icon, Icons.check_circle);
    });

    testWidgets('a search covers all provinces until one is tapped', (
      tester,
    ) async {
      await tester.runAsync(saveFarm); // Swabi, Khyber Pakhtunkhwa
      await pumpApp(tester);
      await tapText(tester, 'صوابی');
      expect(provinceIsSelected(tester, 'خیبر پختونخوا'), isTrue);
      await tester.enterText(find.byType(TextField), 'sukkur');
      await tester.pumpAndSettle();
      expect(find.text('سکھر'), findsOneWidget);

      final punjab = find.widgetWithText(ChoiceChip, 'پنجاب');
      await tester.ensureVisible(punjab);
      await tester.tap(punjab);
      await tester.enterText(find.byType(TextField), 'sukku');
      await tester.pumpAndSettle();
      expect(find.text('سکھر'), findsNothing);
    });

    testWidgets('the farm can be moved by GPS from the list', (tester) async {
      await tester.runAsync(saveFarm);
      await pumpApp(tester);
      await tapText(tester, 'صوابی');
      await tapText(tester, useGps);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('مقام محفوظ ہو گیا: لاچی'), findsOneWidget);
      final saved = await tester.runAsync(profile.get);
      expect((saved!.lat, saved.lng), (33.5, 71.25));
    });

    testWidgets('the farm can be moved by GPS from Settings', (tester) async {
      await tester.runAsync(saveFarm);
      final router = await pumpApp(tester);
      unawaited(router.push('/settings'));
      await tester.pumpAndSettle();
      await tapText(tester, 'تبدیل کریں');
      await tapText(tester, 'میرا کھیت یہیں ہے');
      expect(find.text('کھیت کا مقام'), findsOneWidget);
      expect(find.text('لاچی'), findsOneWidget);
    });

    testWidgets('a refusal in the list keeps the farm and can be retried', (
      tester,
    ) async {
      await tester.runAsync(saveFarm);
      location.failure = LocationFailureReason.denied;
      await pumpApp(tester);
      await tapText(tester, 'صوابی');
      await tapText(tester, useGps);
      expect(find.byType(DistrictPickerScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
      expect((await tester.runAsync(profile.get))!.region!.id, 'swabi');

      location.failure = null;
      await tapText(tester, useGps);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('لاچی'), findsOneWidget);
    });

    testWidgets('leaving while the phone searches does not move the farm', (
      tester,
    ) async {
      await tester.runAsync(saveFarm);
      location.searching = Completer();
      await pumpApp(tester);
      await tapText(tester, 'صوابی');
      await tester.tap(find.text(useGps));
      await tester.pump();
      expect(find.text('مقام تلاش ہو رہا ہے…'), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      location.searching!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect((await tester.runAsync(profile.get))!.region!.id, 'swabi');
    });

    for (final reason in LocationFailureReason.values) {
      testWidgets('${reason.name}: explains and offers districts', (
        tester,
      ) async {
        location.failure = reason;
        await pumpApp(tester);
        await tapText(tester, 'میرا کھیت یہیں ہے');
        expect(find.byType(DistrictPickerScreen), findsOneWidget);
        expect(find.byType(SnackBar), findsOneWidget);
        final canFix =
            reason == LocationFailureReason.gpsOff ||
            reason == LocationFailureReason.deniedForever;
        expect(
          find.byType(SnackBarAction),
          canFix ? findsOneWidget : findsNothing,
        );

        ScaffoldMessenger.of(tester.element(find.byType(DistrictPickerScreen)))
            .clearSnackBars();
        await tester.pumpAndSettle();
        await pickPlace(tester, 'پشاور');
        await tapText(tester, 'تصدیق کریں');
        expect(find.byType(HomeScreen), findsOneWidget);
      });
    }
  });

  group('camera', () {
    setUp(saveFarm);

    testWidgets('the photo is stored with the problem', (tester) async {
      await pumpApp(tester);
      await takePhoto(tester);
      expect(camera.isOpen, isFalse); // Free for other apps.
      await tapText(tester, 'دھبے');
      await tapText(tester, 'محفوظ کریں');
      final logs = await tester.runAsync(() => problems.watchAll().first);
      expect(logs!.single.photoPath, '/photos/1.jpg');
    });

    testWidgets('going back from the tag screen reopens the camera', (
      tester,
    ) async {
      await pumpApp(tester);
      await takePhoto(tester);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byType(CameraCaptureScreen), findsOneWidget);
      expect(camera.isOpen, isTrue);
    });

    testWidgets('without permission a problem can still be logged', (
      tester,
    ) async {
      camera.failure = const CameraFailure(denied: true);
      await pumpApp(tester);
      await tapText(tester, 'کیمرہ');
      expect(find.text('کیمرے کی اجازت نہیں ملی'), findsOneWidget);
      await tapText(tester, 'تصویر کے بغیر جاری رکھیں');
      await tapText(tester, 'دھبے');
      await tapText(tester, 'محفوظ کریں');
      final logs = await tester.runAsync(() => problems.watchAll().first);
      expect(logs!.single.photoPath, isNull);
    });

    testWidgets('a refusal is asked again only after opening settings', (
      tester,
    ) async {
      Future<void> leaveAndReturn() async {
        for (final state in [
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
          await tester.pumpAndSettle();
        }
      }

      camera.failure = const CameraFailure(denied: true);
      await pumpApp(tester);
      await tapText(tester, 'کیمرہ');
      await leaveAndReturn();
      expect(camera.timesOpened, 1);

      await tapText(tester, 'فون کی ترتیبات کھولیں');
      camera.failure = null;
      await leaveAndReturn();
      expect(camera.isOpen, isTrue);
    });

    testWidgets('is released in the background and comes back', (tester) async {
      await pumpApp(tester);
      await tapText(tester, 'کیمرہ');
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(camera.isOpen, isFalse);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(camera.isOpen, isTrue);
    });

    testWidgets('no camera at all still leads to the tag screen', (
      tester,
    ) async {
      camera.failure = const CameraFailure(denied: false);
      await pumpApp(tester);
      await tapText(tester, 'کیمرہ');
      await tapText(tester, 'تصویر کے بغیر جاری رکھیں');
      expect(find.byType(TagProblemScreen), findsOneWidget);
    });
  });

  group('reminders', () {
    setUp(saveFarm);

    testWidgets('follow the crops', (tester) async {
      final router = await pumpApp(tester);
      expect(reminders.scheduled, isEmpty);
      router.go('/crops/add');
      await tester.pumpAndSettle();
      expect(reminders.timesAsked, 0);
      await tapText(tester, 'گندم');
      await tapText(tester, 'محفوظ کریں');
      expect(reminders.timesAsked, 1);
      expect(reminders.scheduled, hasLength(3));
      expect(reminders.scheduled.map((r) => r.id).toSet(), hasLength(3));
      expect(reminders.scheduled.first.body, contains('گندم'));

      await tester.drag(find.text('گندم'), const Offset(330, 0));
      await tester.pumpAndSettle();
      expect(reminders.scheduled, isEmpty);
    });

    testWidgets('the switch turns them off, and on only when allowed', (
      tester,
    ) async {
      await tester.runAsync(
        () => crops.add(cropType: 'wheat', sowingDate: DateTime.now()),
      );
      final router = await pumpApp(tester);
      expect(reminders.scheduled, hasLength(3));
      router.go('/settings');
      await tester.pumpAndSettle();

      await tapText(tester, 'یاد دہانیاں');
      expect(reminders.scheduled, isEmpty);

      reminders.allowed = false;
      await tapText(tester, 'یاد دہانیاں');
      expect(reminders.scheduled, isEmpty);
      expect(find.textContaining('نوٹیفکیشن کی اجازت'), findsOneWidget);

      reminders.allowed = true;
      tester
          .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
          .clearSnackBars();
      await tester.pumpAndSettle();
      await tapText(tester, 'یاد دہانیاں');
      expect(reminders.scheduled, hasLength(3));
    });
  });

  group('helpline', () {
    setUp(saveFarm);

    for (final works in [true, false]) {
      testWidgets(works ? 'opens the dialler' : 'shows the number instead', (
        tester,
      ) async {
        dialler.works = works;
        await tester.runAsync(() => problems.add(category: 'pests'));
        await pumpApp(tester);
        await tapText(tester, 'ریکارڈ');
        await tapText(tester, 'کیڑے مکوڑے');
        await tester.drag(find.byType(ListView).last, const Offset(0, -900));
        await tester.pumpAndSettle();
        // Marked as left-to-right, or it reads 17000-0800.
        expect(find.textContaining('\u20660800-17000\u2069'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.phone_outlined));
        await tester.pumpAndSettle();
        expect(dialler.numbers, ['0800-17000']);
        expect(find.byType(SnackBar), works ? findsNothing : findsOneWidget);
      });
    }
  });
}
