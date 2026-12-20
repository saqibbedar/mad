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

CropsRepository get crops => getIt();
ProblemsRepository get problems => getIt();
ProfileRepository get profile => getIt();

/// A fresh in-memory database behind the real repositories.
Future<void> setUpApp() async {
  await getIt.reset();
  configureDependencies(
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
