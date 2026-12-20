import 'dart:io';

import 'package:crop_and_weather_advisor/data/local/app_database.dart';
import 'package:crop_and_weather_advisor/data/local/seed_regions.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_crops_repository.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_problems_repository.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_profile_repository.dart';
import 'package:crop_and_weather_advisor/domain/entities/problem_log.dart';
import 'package:crop_and_weather_advisor/domain/entities/sync_status.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> markCropsSynced() => db
      .update(db.crops)
      .write(const CropsCompanion(syncStatus: Value(SyncStatus.synced)));

  group('crops', () {
    late DriftCropsRepository repo;
    setUp(() => repo = DriftCropsRepository(db));

    test('a new crop is saved as pending', () async {
      await repo.add(cropType: 'rice', sowingDate: DateTime(2026, 6, 1));
      final crop = (await repo.watchAll().first).single;
      expect(crop.cropType, 'rice');
      expect(crop.sowingDate, DateTime(2026, 6, 1));
      expect(crop.syncStatus, SyncStatus.pending);
    });

    test(
      'remove hides the crop but keeps the row; restore undoes it',
      () async {
        await repo.add(cropType: 'rice', sowingDate: DateTime(2026, 6, 1));
        final id = (await repo.watchAll().first).single.id;
        await markCropsSynced();

        await repo.remove(id);
        expect(await repo.watchAll().first, isEmpty);
        final row = await db.select(db.crops).getSingle();
        expect(row.deletedAt, isNotNull);
        expect(row.syncStatus, SyncStatus.pending);

        await repo.restore(id);
        expect((await repo.watchAll().first).single.id, id);
      },
    );

    test('editing the sowing date makes a synced crop pending again', () async {
      await repo.add(cropType: 'rice', sowingDate: DateTime(2026, 6, 1));
      final id = (await repo.watchAll().first).single.id;
      await markCropsSynced();
      await repo.updateSowingDate(id, DateTime(2026, 6, 9));
      final crop = (await repo.watchAll().first).single;
      expect(crop.sowingDate, DateTime(2026, 6, 9));
      expect(crop.syncStatus, SyncStatus.pending);
    });

    test('a name is trimmed, and a blank one is not stored', () async {
      final sown = DateTime(2026, 6, 1);
      await repo.add(cropType: 'other', cropName: ' آلو ', sowingDate: sown);
      final crop = (await repo.watchAll().first).single;
      expect(crop.cropName, 'آلو');

      await markCropsSynced();
      await repo.rename(crop.id, '  ');
      final renamed = (await repo.watchAll().first).single;
      expect(renamed.cropName, isNull);
      expect(renamed.syncStatus, SyncStatus.pending);
    });

    test('every crop type has four ordered stages', () async {
      final all = await repo.lifecycles();
      expect(all.keys, containsAll(['wheat', 'cotton', 'rice', 'other']));
      for (final l in all.values) {
        expect(l.stages, hasLength(4));
        expect(l.stages.first.startDay, 0);
        expect(l.milestones, hasLength(4));
      }
    });
  });

  group('problems', () {
    late DriftProblemsRepository repo;
    setUp(() => repo = DriftProblemsRepository(db));

    test('keeps the crop, note and weather it was saved with', () async {
      await repo.add(
        category: 'pests',
        cropId: 'c1',
        cropType: 'wheat',
        note: '  on lower leaves ',
        weather: const WeatherSnapshot(
          tempC: 31.5,
          humidityPct: 60,
          rainMm: 0,
          windKmh: 12,
        ),
      );
      final log = (await repo.watchAll().first).single;
      expect(log.cropType, 'wheat');
      expect(log.note, 'on lower leaves');
      expect(log.weather!.tempC, 31.5);
    });

    test('an empty note and missing weather stay null', () async {
      await repo.add(category: 'other', note: '   ');
      final log = (await repo.watchAll().first).single;
      expect(log.note, isNull);
      expect(log.weather, isNull);
    });

    test('remove and restore', () async {
      await repo.add(category: 'spots');
      final id = (await repo.watchAll().first).single.id;
      await repo.remove(id);
      expect(await repo.watchAll().first, isEmpty);
      await repo.restore(id);
      expect(await repo.watchAll().first, hasLength(1));
    });
  });

  group('profile', () {
    late DriftProfileRepository repo;
    setUp(() => repo = DriftProfileRepository(db));

    test('starts without a location', () async {
      expect((await repo.get()).hasLocation, isFalse);
    });

    test('changing a setting keeps the location, and the reverse', () async {
      final swabi = (await repo.regions()).firstWhere((r) => r.id == 'swabi');
      await repo.saveRegion(swabi);
      await repo.setDarkModeEnabled(true);
      var p = await repo.get();
      expect(p.region!.id, 'swabi');
      expect(p.darkModeEnabled, isTrue);

      await repo.saveGpsLocation(lat: 33.5, lng: 71.05);
      p = await repo.get();
      expect(p.region!.id, 'hangu'); // Nearest town to that position.
      expect(p.lat, 33.5);
      expect(p.darkModeEnabled, isTrue);
    });
  });

  test(
    'data is still there after the database is closed and reopened',
    () async {
      // Two databases one after the other is the point of this test.
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
      final dir = await Directory.systemTemp.createTemp('crop_advisor_test');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/db.sqlite');

      final first = AppDatabase.forTesting(NativeDatabase(file));
      await DriftCropsRepository(first)
          .add(cropType: 'maize', sowingDate: DateTime(2026, 3, 1));
      await first.close();

      final second = AppDatabase.forTesting(NativeDatabase(file));
      final crops = await DriftCropsRepository(second).watchAll().first;
      await second.close();
      expect(crops.single.cropType, 'maize');
    },
  );

  group('update from version 1', () {
    // The tables the update touches, as version 1 created them.
    Future<AppDatabase> openOld(String farm) async {
      final updated = AppDatabase.forTesting(
        NativeDatabase.memory(
          setup: (raw) => raw.execute('''
            CREATE TABLE regions (id TEXT NOT NULL, urdu_name TEXT NOT NULL,
              english_name TEXT NOT NULL, lat REAL NOT NULL, lng REAL NOT NULL,
              PRIMARY KEY (id));
            CREATE TABLE user_profile (id INTEGER NOT NULL DEFAULT 1,
              updated_at INTEGER NOT NULL,
              sync_status TEXT NOT NULL DEFAULT 'pending', uid TEXT,
              lat REAL, lng REAL, region_id TEXT REFERENCES regions (id),
              is_anonymous INTEGER NOT NULL DEFAULT 1,
              notifications_enabled INTEGER NOT NULL DEFAULT 1,
              dark_mode_enabled INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (id));
            INSERT INTO regions VALUES
              ('swabi', 'صوابی', 'Swabi', 34.1202, 72.4698);
            INSERT INTO user_profile
              (updated_at, lat, lng, region_id, dark_mode_enabled)
              VALUES (0, $farm, 1);
            CREATE TABLE crops (id TEXT NOT NULL, crop_type TEXT NOT NULL,
              sowing_date INTEGER NOT NULL, deleted_at INTEGER,
              updated_at INTEGER NOT NULL,
              sync_status TEXT NOT NULL DEFAULT 'pending', PRIMARY KEY (id));
            CREATE TABLE problem_logs (id TEXT NOT NULL, category TEXT NOT NULL,
              crop_id TEXT, crop_type TEXT, note TEXT, photo_path TEXT,
              remote_url TEXT, weather_snapshot TEXT,
              logged_at INTEGER NOT NULL, deleted_at INTEGER,
              updated_at INTEGER NOT NULL,
              sync_status TEXT NOT NULL DEFAULT 'pending', PRIMARY KEY (id));
            INSERT INTO crops (id, crop_type, sowing_date, updated_at)
              VALUES ('c', 'other', 0, 0);
            INSERT INTO problem_logs
              (id, category, crop_type, logged_at, updated_at)
              VALUES ('p', 'pests', 'other', 0, 0);
            PRAGMA user_version = 1;
          '''),
        ),
      );
      addTearDown(updated.close);
      return updated;
    }

    test('a picked farm and the settings are kept', () async {
      final repo = DriftProfileRepository(
        await openOld("34.1202, 72.4698, 'swabi'"),
      );
      final p = await repo.get();
      expect(p.region!.id, 'swabi');
      expect(p.darkModeEnabled, isTrue);
      expect(await repo.regions(), hasLength(seedRegions.length));
    });

    test('crops and problems are kept, and a crop can be named', () async {
      final old = await openOld('31.5, 74.3, NULL');
      final repo = DriftCropsRepository(old);
      expect((await repo.watchAll().first).single.cropName, isNull);
      await repo.rename('c', 'آلو');
      expect((await repo.watchAll().first).single.cropName, 'آلو');
      final logs = await DriftProblemsRepository(old).watchAll().first;
      expect((logs.single.id, logs.single.cropName), ('p', null));
    });

    test('a GPS farm keeps its position and gets a name', () async {
      final repo = DriftProfileRepository(await openOld('31.5, 74.3, NULL'));
      final p = await repo.get();
      expect((p.lat, p.lng), (31.5, 74.3));
      expect(p.region!.id, 'lahore');
    });
  });
}
