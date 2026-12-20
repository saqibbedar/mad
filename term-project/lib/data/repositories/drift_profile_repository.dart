import 'package:drift/drift.dart';

import '../../domain/entities/region.dart';
import '../../domain/entities/sync_status.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/nearest_region.dart';
import '../local/app_database.dart';

class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<UserProfile> watch() => _query().watchSingleOrNull().map(_toProfile);

  @override
  Future<UserProfile> get() async =>
      _toProfile(await _query().getSingleOrNull());

  @override
  Future<List<Region>> regions() async =>
      (await _db.select(_db.regions).get()).map(_toRegion).toList();

  @override
  Future<void> saveGpsLocation({
    required double lat,
    required double lng,
  }) async {
    final region = nearestRegion(await regions(), lat: lat, lng: lng);
    await _save(
      UserProfilesCompanion(
        lat: Value(lat),
        lng: Value(lng),
        regionId: Value(region?.id),
      ),
    );
  }

  @override
  Future<void> saveRegion(Region region) => _save(
    UserProfilesCompanion(
      lat: Value(region.lat),
      lng: Value(region.lng),
      regionId: Value(region.id),
    ),
  );

  @override
  Future<void> setNotificationsEnabled(bool value) =>
      _save(UserProfilesCompanion(notificationsEnabled: Value(value)));

  @override
  Future<void> setDarkModeEnabled(bool value) =>
      _save(UserProfilesCompanion(darkModeEnabled: Value(value)));

  // Inserts the row the first time, then changes only the given columns.
  Future<void> _save(UserProfilesCompanion change) => _db
      .into(_db.userProfiles)
      .insertOnConflictUpdate(
        change.copyWith(
          id: const Value(1),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pending),
        ),
      );

  JoinedSelectStatement<HasResultSet, dynamic> _query() =>
      _db.select(_db.userProfiles).join([
        leftOuterJoin(
          _db.regions,
          _db.regions.id.equalsExp(_db.userProfiles.regionId),
        ),
      ])..where(_db.userProfiles.id.equals(1));

  UserProfile _toProfile(TypedResult? result) {
    if (result == null) return const UserProfile();
    final row = result.readTable(_db.userProfiles);
    final region = result.readTableOrNull(_db.regions);
    return UserProfile(
      uid: row.uid,
      lat: row.lat,
      lng: row.lng,
      region: region == null ? null : _toRegion(region),
      isAnonymous: row.isAnonymous,
      notificationsEnabled: row.notificationsEnabled,
      darkModeEnabled: row.darkModeEnabled,
    );
  }

  Region _toRegion(RegionRow row) => Region(
    id: row.id,
    province: row.province,
    urduName: row.urduName,
    englishName: row.englishName,
    lat: row.lat,
    lng: row.lng,
  );
}
