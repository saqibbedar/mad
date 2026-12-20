import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/region.dart' show Province;
import '../../domain/entities/sync_status.dart';
import '../../domain/usecases/nearest_region.dart';
import 'seed_data.dart';
import 'seed_regions.dart';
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
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedRegions();
      await _seedLifecycles();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Bundled data only, and the old ids are kept, so farms still match.
        await m.deleteTable('regions');
        await m.createTable(regions);
        await _seedRegions();
        await _nameGpsFarm();
      }
      if (from < 3) {
        await m.addColumn(crops, crops.cropName);
        await m.addColumn(problemLogs, problemLogs.cropName);
      }
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _seedRegions() => batch((b) {
    b.insertAll(regions, [
      for (final r in seedRegions)
        RegionsCompanion.insert(
          id: r.id,
          province: r.province,
          urduName: r.urduName,
          englishName: r.englishName,
          lat: r.lat,
          lng: r.lng,
        ),
    ]);
  });

  Future<void> _seedLifecycles() => batch((b) {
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

  /// Version 1 saved GPS farms without a place name.
  Future<void> _nameGpsFarm() async {
    final farm = await select(userProfiles).getSingleOrNull();
    final lat = farm?.lat;
    final lng = farm?.lng;
    if (lat == null || lng == null || farm?.regionId != null) return;
    final region = nearestRegion(seedRegions, lat: lat, lng: lng);
    await update(userProfiles)
        .write(UserProfilesCompanion(regionId: Value(region?.id)));
  }
}
