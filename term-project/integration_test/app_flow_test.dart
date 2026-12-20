// Runs the whole app on a phone or emulator, from the first start to a
// logged problem. Hardware, Firebase and the network are the fakes from
// test/, so it changes nothing on the device or in the cloud.
//
//   flutter test integration_test -d <device id>
import 'package:crop_and_weather_advisor/presentation/screens/home_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/my_crops_screen.dart';
import 'package:crop_and_weather_advisor/presentation/screens/problem_log_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/presentation/helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('first start to a crop and a logged problem', (tester) async {
    await setUpApp();

    // First start: the farm is set by GPS.
    final router = await pumpApp(tester);
    await tapText(tester, 'میرا کھیت یہیں ہے');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('لاچی'), findsOneWidget);
    expect(find.text('آج بارش کا امکان ہے، آبپاشی روک دیں'), findsOneWidget);

    // The weekly forecast.
    await tapText(tester, 'سات دن کا موسم · Weekly forecast');
    expect(find.text('آج'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();

    // A crop, with its stage and tasks.
    await tapText(tester, 'فصلیں');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tapText(tester, 'گندم');
    await tapText(tester, 'محفوظ کریں');
    expect(find.byType(MyCropsScreen), findsOneWidget);
    await tapText(tester, 'گندم');
    expect(find.text('موجودہ مرحلہ: بوائی'), findsOneWidget);
    expect(reminders.scheduled, isNotEmpty);
    router.pop();
    await tester.pumpAndSettle();

    // A problem, photographed and tagged with the crop.
    await takePhoto(tester);
    await tapText(tester, 'کیڑے مکوڑے');
    // The "Saved" message of the crop would cover the save button.
    ScaffoldMessenger.of(tester.element(find.byType(Scaffold).last))
        .removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await tapText(tester, 'محفوظ کریں');
    expect(find.byType(ProblemLogScreen), findsOneWidget);
    expect(find.textContaining('گندم · '), findsOneWidget);

    // A restart keeps everything.
    await pumpApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
    await tapText(tester, 'ریکارڈ');
    expect(find.text('کیڑے مکوڑے'), findsOneWidget);
  });
}
