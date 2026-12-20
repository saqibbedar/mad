import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/crop.dart';
import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/sync_status.dart';
import '../../domain/repositories/crops_repository.dart';
import '../local/app_database.dart';

class DriftCropsRepository implements CropsRepository {
  DriftCropsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Crop>> watchAll() =>
      (_db.select(_db.crops)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.desc(t.sowingDate),
              (t) => OrderingTerm.asc(t.id),
            ]))
          .watch()
          .map((rows) => rows.map(_toCrop).toList());

  @override
  Future<Map<String, CropLifecycle>> lifecycles() async {
    final stages = await (_db.select(
      _db.cropLifecycles,
    )..orderBy([(t) => OrderingTerm.asc(t.startDay)])).get();
    final milestones = await _db.select(_db.cropMilestones).get();
    return {
      for (final type in {for (final s in stages) s.cropType})
        type: CropLifecycle(
          cropType: type,
          stages: [
            for (final s in stages.where((s) => s.cropType == type))
              StageWindow(
                stage: s.stage,
                startDay: s.startDay,
                endDay: s.endDay,
              ),
          ],
          milestones: [
            for (final m in milestones.where((m) => m.cropType == type))
              Milestone(
                kind: m.kind,
                day: m.day,
                repeatEveryDays: m.repeatEveryDays,
              ),
          ],
        ),
    };
  }

  @override
  Future<void> add({
    required String cropType,
    required DateTime sowingDate,
    String? cropName,
  }) => _db
      .into(_db.crops)
      .insert(
        CropsCompanion.insert(
          id: const Uuid().v4(),
          cropType: cropType,
          cropName: Value(_textOrNull(cropName)),
          sowingDate: sowingDate,
          updatedAt: DateTime.now(),
        ),
      );

  @override
  Future<void> rename(String id, String cropName) =>
      _change(id, CropsCompanion(cropName: Value(_textOrNull(cropName))));

  @override
  Future<void> updateSowingDate(String id, DateTime sowingDate) =>
      _change(id, CropsCompanion(sowingDate: Value(sowingDate)));

  @override
  Future<void> remove(String id) =>
      _change(id, CropsCompanion(deletedAt: Value(DateTime.now())));

  @override
  Future<void> restore(String id) =>
      _change(id, const CropsCompanion(deletedAt: Value(null)));

  String? _textOrNull(String? text) {
    final trimmed = text?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  // Every change goes back to pending, so the sync step picks it up.
  Future<void> _change(String id, CropsCompanion change) =>
      (_db.update(_db.crops)..where((t) => t.id.equals(id))).write(
        change.copyWith(
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pending),
        ),
      );

  Crop _toCrop(CropRow row) => Crop(
    id: row.id,
    cropType: row.cropType,
    cropName: row.cropName,
    sowingDate: row.sowingDate,
    updatedAt: row.updatedAt,
    syncStatus: row.syncStatus,
  );
}
