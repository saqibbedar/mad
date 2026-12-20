import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/sync_status.dart';
import 'seed_data.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Regions,
    UserProfiles,
    Crops,
    CropLifecycles,
    CropMilestones,
    ProblemLogs,
    WeatherCache,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'crop_advisor'));

  /// Tests pass an in-memory database here.
  AppDatabase.forTesting(super.executor);

  // Raise this and add an onUpgrade step whenever a table changes.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedReferenceData();
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _seedReferenceData() => batch((b) {
    b.insertAll(regions, [
      for (final r in seedRegions)
        RegionsCompanion.insert(
          id: r.id,
          urduName: r.urduName,
          englishName: r.englishName,
          lat: r.lat,
          lng: r.lng,
        ),
    ]);
    for (final lifecycle in seedLifecycles) {
      b.insertAll(cropLifecycles, [
        for (final s in lifecycle.stages)
          CropLifecyclesCompanion.insert(
            cropType: lifecycle.cropType,
            stage: s.stage,
            startDay: s.startDay,
            endDay: s.endDay,
          ),
      ]);
      b.insertAll(cropMilestones, [
        for (final m in lifecycle.milestones)
          CropMilestonesCompanion.insert(
            cropType: lifecycle.cropType,
            kind: m.kind,
            day: m.day,
            repeatEveryDays: Value(m.repeatEveryDays),
          ),
      ]);
    }
  });
}
