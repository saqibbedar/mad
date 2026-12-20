import 'package:crop_and_weather_advisor/data/local/seed_data.dart';
import 'package:crop_and_weather_advisor/domain/entities/crop.dart';
import 'package:crop_and_weather_advisor/domain/entities/crop_lifecycle.dart';
import 'package:crop_and_weather_advisor/domain/usecases/calculate_crop_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const calculate = CalculateCropProgress();
  final wheat = seedLifecycles.firstWhere((l) => l.cropType == 'wheat');
  final sown = DateTime(2026, 11, 12, 18);
  final crop = Crop(
    id: 'a',
    cropType: 'wheat',
    sowingDate: sown,
    updatedAt: sown,
  );

  test('matches the wireframe: day 3, irrigation in 18, weeding in 25', () {
    final p = calculate(crop, wheat, today: DateTime(2026, 11, 15, 6));
    expect(p.day, 3);
    expect(p.stage, GrowthStage.sowing);
    int left(MilestoneKind k) =>
        p.upcoming.firstWhere((m) => m.kind == k).daysLeft;
    expect(left(MilestoneKind.irrigation), 18);
    expect(left(MilestoneKind.weeding), 25);
    expect(left(MilestoneKind.inspection), 4);
  });

  test('the stage changes exactly on its start day', () {
    GrowthStage on(int day) =>
        calculate(crop, wheat, today: DateTime(2026, 11, 12 + day)).stage;
    expect(on(19), GrowthStage.sowing);
    expect(on(20), GrowthStage.growth);
    expect(on(90), GrowthStage.flowering);
    expect(on(120), GrowthStage.harvest);
  });

  test('a task due today is shown, a past one is not', () {
    final p = calculate(crop, wheat, today: DateTime(2026, 12, 3));
    expect(p.upcoming.first.kind, MilestoneKind.irrigation);
    expect(p.upcoming.first.daysLeft, 0);
    final later = calculate(crop, wheat, today: DateTime(2026, 12, 4));
    expect(
      later.upcoming.any((m) => m.kind == MilestoneKind.irrigation),
      isFalse,
    );
  });

  test('progress stops at 100% and no task is left after harvest', () {
    final p = calculate(crop, wheat, today: DateTime(2028));
    expect(p.fraction, 1);
    expect(p.upcoming, isEmpty);
  });

  test('a sowing date in the future counts as day 0', () {
    expect(calculate(crop, wheat, today: DateTime(2026, 11)).day, 0);
  });
}
