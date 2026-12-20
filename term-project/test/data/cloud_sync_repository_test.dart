import 'package:crop_and_weather_advisor/data/local/app_database.dart';
import 'package:crop_and_weather_advisor/data/repositories/cloud_sync_repository.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_crops_repository.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_problems_repository.dart';
import 'package:crop_and_weather_advisor/data/repositories/drift_profile_repository.dart';
import 'package:crop_and_weather_advisor/domain/entities/problem_log.dart';
import 'package:crop_and_weather_advisor/domain/services/auth_service.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes.dart';

/// One phone with its own database, sharing [cloud] with the others.
class Phone {
  Phone(FakeCloud cloud)
    : db = AppDatabase.forTesting(NativeDatabase.memory()) {
    addTearDown(db.close);
    sync = CloudSyncRepository(db, cloud);
    crops = DriftCropsRepository(db);
    problems = DriftProblemsRepository(db);
    profile = DriftProfileRepository(db);
  }

  final AppDatabase db;
  late final CloudSyncRepository sync;
  late final DriftCropsRepository crops;
  late final DriftProblemsRepository problems;
  late final DriftProfileRepository profile;

  Future<void> syncAs(String uid, {bool isGuest = true}) async {
    await sync.setAccount(Account(uid: uid, isGuest: isGuest));
    await sync.sync(uid);
  }

  Future<int> pending() async => (await sync.watchCounts().first).pending;
}

void main() {
  // Several phones at once are the point of these tests.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late FakeCloud cloud;
  late Phone phone;
  setUp(() {
    cloud = FakeCloud();
    phone = Phone(cloud);
  });

  final sown = DateTime(2026, 11, 1);

  test('everything is uploaded below the own user id', () async {
    await phone.profile.saveGpsLocation(lat: 31.5, lng: 74.3);
    await phone.crops.add(cropType: 'wheat', sowingDate: sown);
    await phone.problems.add(
      category: 'spots',
      photoPath: '/photos/1.jpg',
      weather: const WeatherSnapshot(tempC: 20, rainMm: 1, windKmh: 5),
    );
    expect(await phone.pending(), 3);

    await phone.syncAs('a');
    expect(await phone.sync.watchCounts().first, (pending: 0, synced: 3));
    expect(cloud.documents.keys, everyElement(startsWith('users/a')));
    expect(cloud.documents['users/a']!['regionId'], 'lahore');
    final log = (await cloud.readAll('users/a/problem_logs')).values.single;
    expect(log['weather'], containsPair('tempC', 20));
    expect(log.containsKey('photoPath'), isFalse);
  });

  test('a new phone gets the records back', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    await phone.problems.add(
      category: 'pests',
      note: 'نوٹ',
      weather: const WeatherSnapshot(tempC: 20, rainMm: 1, windKmh: 5),
    );
    await phone.syncAs('a', isGuest: false);

    final other = Phone(cloud);
    await other.syncAs('a', isGuest: false);
    final crop = (await other.crops.watchAll().first).single;
    expect((crop.cropType, crop.sowingDate), ('rice', sown));
    final log = (await other.problems.watchAll().first).single;
    expect((log.note, log.weather!.tempC), ('نوٹ', 20));
    expect(await other.pending(), 0);
  });

  test('the own name of a crop reaches a new phone', () async {
    await phone.crops.add(cropType: 'other', cropName: 'آلو', sowingDate: sown);
    await phone.problems.add(
      category: 'pests',
      cropType: 'other',
      cropName: 'آلو',
    );
    await phone.syncAs('a', isGuest: false);

    final other = Phone(cloud);
    await other.syncAs('a', isGuest: false);
    expect((await other.crops.watchAll().first).single.cropName, 'آلو');
    expect((await other.problems.watchAll().first).single.cropName, 'آلو');
  });

  test('a delete reaches the other phone', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    await phone.syncAs('a');
    final other = Phone(cloud);
    await other.syncAs('a');

    // Dates are stored in whole seconds.
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await phone.crops.remove((await phone.crops.watchAll().first).single.id);
    expect(await phone.pending(), 1);
    await phone.syncAs('a');
    await other.syncAs('a');
    expect(await other.crops.watchAll().first, isEmpty);
  });

  test('the newest change wins, whichever phone syncs last', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    await phone.syncAs('a');
    final other = Phone(cloud);
    await other.syncAs('a');
    final id = (await phone.crops.watchAll().first).single.id;

    await other.crops.updateSowingDate(id, DateTime(2026, 11, 5));
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await phone.crops.updateSowingDate(id, DateTime(2026, 11, 9));
    await phone.syncAs('a');
    await other.syncAs('a');
    for (final p in [phone, other]) {
      final crop = (await p.crops.watchAll().first).single;
      expect(crop.sowingDate, DateTime(2026, 11, 9));
    }
  });

  test('without internet everything stays in the queue', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    cloud.reachable = false;
    await expectLater(phone.syncAs('a'), throwsException);
    expect(await phone.pending(), 1);
    expect(await phone.crops.watchAll().first, hasLength(1));
  });

  test('one refused record does not hold back the others', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    await phone.crops.add(cropType: 'wheat', sowingDate: sown);
    final id = (await phone.crops.watchAll().first).first.id;
    cloud.refused.add('users/a/crops/$id');
    await expectLater(phone.syncAs('a'), throwsException);
    expect(await phone.pending(), 1);
  });

  test('a change made during the upload stays in the queue', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    final id = (await phone.crops.watchAll().first).single.id;
    cloud.duringWrite = () async {
      cloud.duringWrite = null;
      await phone.crops.updateSowingDate(id, DateTime(2026, 11, 9));
    };
    await phone.syncAs('a');
    expect(await phone.pending(), 1);
    await phone.syncAs('a');
    expect(
      cloud.documents['users/a/crops/$id']!['sowingDate'],
      DateTime(2026, 11, 9),
    );
  });

  test('securing a guest account uploads nothing again', () async {
    await phone.crops.add(cropType: 'rice', sowingDate: sown);
    await phone.syncAs('a');
    await phone.sync.setAccount(const Account(uid: 'a', isGuest: false));
    expect(await phone.pending(), 0);
    expect((await phone.profile.get()).isAnonymous, isFalse);
  });

  test('opening another account brings both sets of records', () async {
    final old = Phone(cloud);
    await old.crops.add(cropType: 'rice', sowingDate: sown);
    await old.syncAs('existing', isGuest: false);

    await phone.crops.add(cropType: 'wheat', sowingDate: sown);
    await phone.syncAs('guest');
    await phone.syncAs('existing', isGuest: false);
    expect(await phone.crops.watchAll().first, hasLength(2));
    expect(await cloud.readAll('users/existing/crops'), hasLength(2));
  });

  test('a saved farm is restored before one is chosen here', () async {
    await phone.profile.saveGpsLocation(lat: 31.5, lng: 74.3);
    await phone.profile.setDarkModeEnabled(true);
    await phone.syncAs('a');
    final other = Phone(cloud);
    await other.syncAs('a');
    final p = await other.profile.get();
    expect((p.lat, p.region!.id, p.darkModeEnabled), (31.5, 'lahore', true));
  });

  test('a document that cannot be read is skipped', () async {
    cloud.documents['users/a/crops/bad'] = {'cropType': 7};
    cloud.documents['users/a/crops/good'] = {
      'cropType': 'rice',
      'sowingDate': sown,
      'updatedAt': sown,
      'deletedAt': null,
    };
    await phone.syncAs('a');
    expect((await phone.crops.watchAll().first).single.id, 'good');
  });
}
