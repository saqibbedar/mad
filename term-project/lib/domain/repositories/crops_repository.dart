import '../entities/crop.dart';
import '../entities/crop_lifecycle.dart';

/// Screens and use cases know this contract, never the database behind it.
abstract class CropsRepository {
  /// Active crops, newest sowing first. Emits again after every change.
  Stream<List<Crop>> watchAll();

  /// Reference data by crop type.
  Future<Map<String, CropLifecycle>> lifecycles();

  /// [cropName] is the farmer's own name. A blank one is not stored.
  Future<void> add({
    required String cropType,
    required DateTime sowingDate,
    String? cropName,
  });
  Future<void> rename(String id, String cropName);
  Future<void> updateSowingDate(String id, DateTime sowingDate);
  Future<void> remove(String id);

  /// Undoes [remove].
  Future<void> restore(String id);
}
