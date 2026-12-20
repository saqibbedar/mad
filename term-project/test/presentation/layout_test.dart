import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  const routes = [
    '/location',
    '/districts',
    '/',
    '/forecast',
    '/crops',
    '/crops/add',
    '/crops/:crop',
    '/camera',
    '/problems/tag',
    '/problems',
    '/problems/:problem',
    '/settings',
  ];

  for (final (width, textScale) in [
    (360.0, 1.0),
    (360.0, 1.3), // the system's large text setting
    (600.0, 1.0),
    (1000.0, 1.0),
  ]) {
    for (final route in routes) {
      testWidgets('$route fits at ${width.round()}px, text x$textScale', (
        tester,
      ) async {
        late String cropId;
        late String problemId;
        await tester.runAsync(() async {
          await setUpApp();
          await profile.saveGpsLocation(lat: 34.1234, lng: 72.1234);
          for (final type in ['wheat', 'sugarcane']) {
            await crops.add(cropType: type, sowingDate: DateTime.now());
          }
          // The longest name allowed. This is the crop that gets opened.
          await crops.add(
            cropType: 'other',
            cropName: 'لمبا نام ' * 4 + 'پیاز',
            sowingDate: DateTime.now(),
          );
          await problems.add(category: 'pests', cropType: 'wheat', note: 'نوٹ');
          cropId = (await crops.watchAll().first)
              .firstWhere((c) => c.cropName != null)
              .id;
          problemId = (await problems.watchAll().first).single.id;
        });

        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.platformDispatcher.clearAllTestValues);
        final router = await pumpApp(tester, width: width);
        router.go(
          route
              .replaceFirst(':crop', cropId)
              .replaceFirst(':problem', problemId),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.textContaining('Item not found'), findsNothing);
      });
    }
  }
}
