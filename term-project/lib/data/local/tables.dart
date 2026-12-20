import 'package:drift/drift.dart';

import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/region.dart' show Province;
import '../../domain/entities/sync_status.dart';

/// Columns shared by every table that is copied to Firestore.
mixin Syncable on Table {
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncStatus =>
      textEnum<SyncStatus>().withDefault(Constant(SyncStatus.pending.name))();
}

@DataClassName('RegionRow')
class Regions extends Table {
  TextColumn get id => text()();
  TextColumn get province => textEnum<Province>()();
  TextColumn get urduName => text()();
  TextColumn get englishName => text()();
  RealColumn get lat => real()();
  RealColumn get lng => real()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Holds one row at most, with id 1.
@DataClassName('UserProfileRow')
class UserProfiles extends Table with Syncable {
  @override
  String get tableName => 'user_profile';

  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get uid => text().nullable()();
  RealColumn get lat => real().nullable()();
  RealColumn get lng => real().nullable()();

  /// The picked place, or the one nearest to the GPS position.
  TextColumn get regionId => text().nullable().references(Regions, #id)();
  BoolColumn get isAnonymous => boolean().withDefault(const Constant(true))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get darkModeEnabled =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CropRow')
class Crops extends Table with Syncable {
  TextColumn get id => text()();
  TextColumn get cropType => text()();
  TextColumn get cropName => text().nullable()();
  DateTimeColumn get sowingDate => dateTime()();

  /// Set instead of deleting the row, so the delete can be synced later.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CropLifecycleRow')
class CropLifecycles extends Table {
  @override
  String get tableName => 'crop_lifecycle';

  TextColumn get cropType => text()();
  TextColumn get stage => textEnum<GrowthStage>()();
  IntColumn get startDay => integer()();
  IntColumn get endDay => integer()();

  @override
  Set<Column> get primaryKey => {cropType, stage};
}

@DataClassName('CropMilestoneRow')
class CropMilestones extends Table {
  TextColumn get cropType => text()();
  TextColumn get kind => textEnum<MilestoneKind>()();
  IntColumn get day => integer()();
  IntColumn get repeatEveryDays => integer().nullable()();

  @override
  Set<Column> get primaryKey => {cropType, kind};
}

@DataClassName('ProblemLogRow')
class ProblemLogs extends Table with Syncable {
  TextColumn get id => text()();
  TextColumn get category => text()();
  TextColumn get cropId => text().nullable()();
  TextColumn get cropType => text().nullable()();
  TextColumn get cropName => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get remoteUrl => text().nullable()();

  /// JSON copy of the weather on the day of logging.
  TextColumn get weatherSnapshot => text().nullable()();
  DateTimeColumn get loggedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The last Open-Meteo answer for each farm location.
@DataClassName('WeatherCacheRow')
class WeatherCache extends Table {
  RealColumn get lat => real()();
  RealColumn get lng => real()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get lastUpdated => dateTime()();

  @override
  Set<Column> get primaryKey => {lat, lng};
}
