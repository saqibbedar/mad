import 'package:crop_and_weather_advisor/data/local/seed_data.dart';
import 'package:crop_and_weather_advisor/domain/entities/crop.dart';
import 'package:crop_and_weather_advisor/domain/entities/crop_lifecycle.dart';
import 'package:crop_and_weather_advisor/domain/usecases/calculate_crop_progress.dart';
import 'package:crop_and_weather_advisor/domain/usecases/plan_reminders.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final wheat = seedLifecycles.firstWhere((l) => l.cropType == 'wheat');
  final sown = DateTime(2026, 11, 12);
  final crop = Crop(
    id: 'a',
    cropType: 'wheat',
    sowingDate: sown,
    updatedAt: sown,
  );
  List<PlannedReminder> plan(DateTime calculated, DateTime now) =>
      const PlanReminders()([
        const CalculateCropProgress()(crop, wheat, today: calculated),
      ], now);

  test('plans each coming task for 7 in the morning, without inspections', () {
    final now = DateTime(2026, 11, 15, 12);
    final planned = plan(now, now);
    expect(
      {for (final r in planned) r.kind: r.at},
      {
        MilestoneKind.irrigation: DateTime(2026, 12, 3, 7),
        MilestoneKind.weeding: DateTime(2026, 12, 10, 7),
        MilestoneKind.harvest: DateTime(2027, 3, 12, 7),
      },
    );
  });

  test('skips a task of today once 7 o\'clock has passed', () {
    bool hasIrrigation(DateTime now) =>
        plan(now, now).any((r) => r.kind == MilestoneKind.irrigation);
    expect(hasIrrigation(DateTime(2026, 12, 3, 6, 59)), isTrue);
    expect(hasIrrigation(DateTime(2026, 12, 3, 7, 1)), isFalse);
  });

  test('dates do not move when the progress is from yesterday', () {
    final now = DateTime(2026, 11, 16, 8);
    final fromYesterday = plan(DateTime(2026, 11, 15), now);
    expect(fromYesterday.map((r) => r.at), plan(now, now).map((r) => r.at));
  });
}
