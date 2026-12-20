import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/problem_log.dart';
import '../../domain/entities/sync_status.dart';
import '../../domain/repositories/problems_repository.dart';
import '../local/app_database.dart';

class DriftProblemsRepository implements ProblemsRepository {
  DriftProblemsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ProblemLog>> watchAll() =>
      (_db.select(_db.problemLogs)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.desc(t.loggedAt),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .watch()
          .map((rows) => rows.map(_toLog).toList());

  @override
  Future<void> add({
    required String category,
    String? cropId,
    String? cropType,
    String? cropName,
    String? note,
    String? photoPath,
    WeatherSnapshot? weather,
  }) {
    final now = DateTime.now();
    final trimmed = note?.trim() ?? '';
    return _db
        .into(_db.problemLogs)
        .insert(
          ProblemLogsCompanion.insert(
            id: const Uuid().v4(),
            category: category,
            cropId: Value(cropId),
            cropType: Value(cropType),
            cropName: Value(cropName),
            note: Value(trimmed.isEmpty ? null : trimmed),
            photoPath: Value(photoPath),
            weatherSnapshot: Value(weather == null ? null : _encode(weather)),
            loggedAt: now,
            updatedAt: now,
          ),
        );
  }

  @override
  Future<void> remove(String id) => _setDeletedAt(id, DateTime.now());

  @override
  Future<void> restore(String id) => _setDeletedAt(id, null);

  Future<void> _setDeletedAt(String id, DateTime? deletedAt) =>
      (_db.update(_db.problemLogs)..where((t) => t.id.equals(id))).write(
        ProblemLogsCompanion(
          deletedAt: Value(deletedAt),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pending),
        ),
      );

  ProblemLog _toLog(ProblemLogRow row) => ProblemLog(
    id: row.id,
    category: row.category,
    cropId: row.cropId,
    cropType: row.cropType,
    cropName: row.cropName,
    note: row.note,
    photoPath: row.photoPath,
    remoteUrl: row.remoteUrl,
    weather: row.weatherSnapshot == null ? null : _decode(row.weatherSnapshot!),
    loggedAt: row.loggedAt,
    updatedAt: row.updatedAt,
    syncStatus: row.syncStatus,
  );

  String _encode(WeatherSnapshot w) => jsonEncode({
    'tempC': w.tempC,
    'humidityPct': w.humidityPct,
    'rainMm': w.rainMm,
    'windKmh': w.windKmh,
  });

  WeatherSnapshot _decode(String json) {
    final m = jsonDecode(json) as Map<String, dynamic>;
    return WeatherSnapshot(
      tempC: (m['tempC'] as num).toDouble(),
      humidityPct: (m['humidityPct'] as num?)?.round(),
      rainMm: (m['rainMm'] as num).toDouble(),
      windKmh: (m['windKmh'] as num).toDouble(),
    );
  }
}
