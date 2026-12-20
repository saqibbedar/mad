import 'package:crop_and_weather_advisor/app/router.dart';
import 'package:crop_and_weather_advisor/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const routes = [
    '/splash',
    '/location',
    '/districts',
    '/',
    '/forecast',
    '/crops',
    '/crops/add',
    '/crops/1',
    '/camera',
    '/problems/tag',
    '/problems',
    '/problems/1',
    '/settings',
  ];
  for (final w in [360.0, 600.0, 1000.0]) {
    for (final r in routes) {
      testWidgets('$r @ $w', (tester) async {
        tester.view.physicalSize = Size(w, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        appRouter.go(r);
        await tester.pumpWidget(const ProviderScope(child: CropAdvisorApp()));
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
