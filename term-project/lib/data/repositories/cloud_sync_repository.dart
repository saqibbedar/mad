import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/sync_status.dart';
import '../../domain/repositories/sync_repository.dart';
import '../../domain/services/auth_service.dart';
import '../local/app_database.dart';
import '../remote/cloud_store.dart';

/// Copies SQLite to `users/{uid}` in the cloud and back.
///
/// Photos stay on the phone, and so do the bundled tables and the weather.
class CloudSyncRepository implements SyncRepository {
  CloudSyncRepository(this._db, this._cloud);

  final AppDatabase _db;
  final CloudStore _cloud;

  static const _pending = Constant('pending');

  @override
  Stream<SyncCounts> watchCounts() {
    final records = _db.customSelect(
      'SELECT COUNT(*) FILTER (WHERE sync_status = ?1) AS pending, '
      'COUNT(*) FILTER (WHERE sync_status <> ?1 AND deleted_at IS NULL) '
      'AS synced FROM ('
      'SELECT sync_status, deleted_at FROM crops '
      'UNION ALL SELECT sync_status, deleted_at FROM problem_logs '
      'UNION ALL SELECT sync_status, NULL FROM user_profile '
      'WHERE lat IS NOT NULL)',
      variables: [Variable(_pending.value)],
      readsFrom: {_db.crops, _db.problemLogs, _db.userProfiles},
    );
    return records.watchSingle().map(
      (row) =>
          (pending: row.read<int>('pending'), synced: row.read<int>('synced')),
    );
  }

  @override
  Future<void> setAccount(Account account) => _db.transaction(() async {
    // Before the first farm there is no row. The old date lets any saved
    // profile from the cloud win over this empty one.
    await _db
        .into(_db.userProfiles)
        .insert(
          UserProfilesCompanion.insert(
            id: const Value(1), // SQLite would count up instead.
            updatedAt: DateTime.fromMillisecondsSinceEpoch(0),
            syncStatus: const Value(SyncStatus.synced),
          ),
          mode: InsertMode.insertOrIgnore,
        );
    final old = await _db.select(_db.userProfiles).getSingle();
    if (old.uid == account.uid && old.isAnonymous == account.isGuest) return;
    await _db
        .update(_db.userProfiles)
        .write(
          UserProfilesCompanion(
            uid: Value(account.uid),
            isAnonymous: Value(account.isGuest),
          ),
        );
    if (old.uid != null && old.uid != account.uid) await queueAll();
  });

  @override
  Future<void> queueAll() => _db.transaction(() async {
    const queued = Value(SyncStatus.pending);
    await _db.update(_db.crops).write(const CropsCompanion(syncStatus: queued));
    await _db
        .update(_db.problemLogs)
        .write(const ProblemLogsCompanion(syncStatus: queued));
    await _db
        .update(_db.userProfiles)
        .write(const UserProfilesCompanion(syncStatus: queued));
  });

  @override
  Future<void> deleteCloud(String uid) async {
    final root = 'users/$uid';
    for (final collection in ['$root/crops', '$root/problem_logs']) {
      final documents = await _cloud.readAll(collection);
      await Future.wait(
        documents.keys.map((id) => _cloud.delete('$collection/$id')),
      );
    }
    await _cloud.delete(root);
  }

  @override
  Future<void> deleteLocal() => _db.transaction(() async {
    await _db.delete(_db.crops).go();
    await _db.delete(_db.problemLogs).go();
    await _db.delete(_db.userProfiles).go();
    await _db.delete(_db.weatherCache).go();
  });

  @override
  Future<void> sync(String uid) async {
    final root = 'users/$uid';
    await _pullProfile(root);
    await _pullCrops(root);
    await _pullProblems(root);

    // One refused record must not hold back the others.
    final failures = [
      ...await _pushProfile(root),
      ...await _pushCrops(root),
      ...await _pushProblems(root),
    ];
    if (failures.isNotEmpty) throw failures.first;
  }

  // Download

  Future<void> _pullProfile(String root) async {
    final data = await _cloud.read(root);
    if (data == null) return;
    await _keepReadable(root, () async {
      final updatedAt = data['updatedAt']! as DateTime;
      final local = await _db.select(_db.userProfiles).getSingle();
      if (!updatedAt.isAfter(local.updatedAt)) return;
      final regionId = data['regionId'] as String?;
      final known = await (_db.select(
        _db.regions,
      )..where((t) => t.id.equalsNullable(regionId))).getSingleOrNull();
      await _db
          .update(_db.userProfiles)
          .write(
            UserProfilesCompanion(
              lat: Value((data['lat']! as num).toDouble()),
              lng: Value((data['lng']! as num).toDouble()),
              regionId: Value(known?.id),
              notificationsEnabled: Value(
                data['notificationsEnabled']! as bool,
              ),
              darkModeEnabled: Value(data['darkModeEnabled']! as bool),
              updatedAt: Value(updatedAt),
              syncStatus: const Value(SyncStatus.synced),
            ),
          );
    });
  }

  Future<void> _pullCrops(String root) async {
    final remote = await _cloud.readAll('$root/crops');
    await _db.transaction(() async {
      final local = {
        for (final row in await _db.select(_db.crops).get())
          row.id: row.updatedAt,
      };
      for (final MapEntry(key: id, value: data) in remote.entries) {
        await _keepReadable(id, () async {
          final updatedAt = data['updatedAt']! as DateTime;
          if (!_isNewer(updatedAt, local[id])) return;
          await _db
              .into(_db.crops)
              .insertOnConflictUpdate(
                CropsCompanion.insert(
                  id: id,
                  cropType: data['cropType']! as String,
                  cropName: Value(data['cropName'] as String?),
                  sowingDate: data['sowingDate']! as DateTime,
                  deletedAt: Value(data['deletedAt'] as DateTime?),
                  updatedAt: updatedAt,
                  syncStatus: const Value(SyncStatus.synced),
                ),
              );
        });
      }
    });
  }

  Future<void> _pullProblems(String root) async {
    final remote = await _cloud.readAll('$root/problem_logs');
    await _db.transaction(() async {
      final local = {
        for (final row in await _db.select(_db.problemLogs).get())
          row.id: row.updatedAt,
      };
      for (final MapEntry(key: id, value: data) in remote.entries) {
        await _keepReadable(id, () async {
          final updatedAt = data['updatedAt']! as DateTime;
          if (!_isNewer(updatedAt, local[id])) return;
          final weather = data['weather'] as Map?;
          await _db
              .into(_db.problemLogs)
              .insertOnConflictUpdate(
                // Leaves photoPath alone: only this phone knows it.
                ProblemLogsCompanion.insert(
                  id: id,
                  category: data['category']! as String,
                  cropId: Value(data['cropId'] as String?),
                  cropType: Value(data['cropType'] as String?),
                  cropName: Value(data['cropName'] as String?),
                  note: Value(data['note'] as String?),
                  weatherSnapshot: Value(
                    weather == null ? null : jsonEncode(weather),
                  ),
                  loggedAt: data['loggedAt']! as DateTime,
                  deletedAt: Value(data['deletedAt'] as DateTime?),
                  updatedAt: updatedAt,
                  syncStatus: const Value(SyncStatus.synced),
                ),
              );
        });
      }
    });
  }

  bool _isNewer(DateTime remote, DateTime? local) =>
      local == null || remote.isAfter(local);

  /// Skips a document this version of the app cannot read.
  Future<void> _keepReadable(String id, Future<void> Function() save) async {
    try {
      await save();
    } on TypeError catch (e) {
      debugPrint('Skipped cloud record $id: $e');
    }
  }

  // Upload

  Future<List<Object>> _pushProfile(String root) async {
    final rows =
        await (_db.select(_db.userProfiles)..where(
              (t) => t.syncStatus.equalsExp(_pending) & t.lat.isNotNull(),
            ))
            .get();
    return _push(
      rows,
      path: (_) => root,
      data: (row) => {
        'lat': row.lat,
        'lng': row.lng,
        'regionId': row.regionId,
        'notificationsEnabled': row.notificationsEnabled,
        'darkModeEnabled': row.darkModeEnabled,
        'updatedAt': row.updatedAt,
      },
      reload: (_) => _db.select(_db.userProfiles).getSingleOrNull(),
      markSynced: (_) => _db
          .update(_db.userProfiles)
          .write(
            const UserProfilesCompanion(syncStatus: Value(SyncStatus.synced)),
          ),
    );
  }

  Future<List<Object>> _pushCrops(String root) async {
    final rows = await (_db.select(
      _db.crops,
    )..where((t) => t.syncStatus.equalsExp(_pending))).get();
    return _push(
      rows,
      path: (row) => '$root/crops/${row.id}',
      data: (row) => {
        'cropType': row.cropType,
        'cropName': ?row.cropName,
        'sowingDate': row.sowingDate,
        'updatedAt': row.updatedAt,
        'deletedAt': row.deletedAt,
      },
      reload: (row) => (_db.select(
        _db.crops,
      )..where((t) => t.id.equals(row.id))).getSingleOrNull(),
      markSynced: (row) =>
          (_db.update(_db.crops)..where((t) => t.id.equals(row.id))).write(
            const CropsCompanion(syncStatus: Value(SyncStatus.synced)),
          ),
    );
  }

  Future<List<Object>> _pushProblems(String root) async {
    final rows = await (_db.select(
      _db.problemLogs,
    )..where((t) => t.syncStatus.equalsExp(_pending))).get();
    return _push(
      rows,
      path: (row) => '$root/problem_logs/${row.id}',
      data: (row) => {
        'category': row.category,
        'cropId': row.cropId,
        'cropType': row.cropType,
        'cropName': ?row.cropName,
        'note': row.note,
        'weather': row.weatherSnapshot == null
            ? null
            : jsonDecode(row.weatherSnapshot!),
        'loggedAt': row.loggedAt,
        'updatedAt': row.updatedAt,
        'deletedAt': row.deletedAt,
      },
      reload: (row) => (_db.select(
        _db.problemLogs,
      )..where((t) => t.id.equals(row.id))).getSingleOrNull(),
      markSynced: (row) =>
          (_db.update(
            _db.problemLogs,
          )..where((t) => t.id.equals(row.id))).write(
            const ProblemLogsCompanion(syncStatus: Value(SyncStatus.synced)),
          ),
    );
  }

  /// Returns what went wrong, so that every row gets its turn.
  Future<List<Object>> _push<R>(
    List<R> rows, {
    required String Function(R) path,
    required CloudData Function(R) data,
    required Future<R?> Function(R) reload,
    required Future<void> Function(R) markSynced,
  }) async {
    final failures = <Object>[];
    Future<void> upload(R row) async {
      try {
        await _cloud.write(path(row), data(row));
        await _db.transaction(() async {
          // Changed again during the upload? Then it has to go once more.
          if (await reload(row) == row) await markSynced(row);
        });
      } on Exception catch (e) {
        debugPrint('Could not upload ${path(row)}: $e');
        failures.add(e);
      }
    }

    await Future.wait(rows.map(upload));
    return failures;
  }
}
