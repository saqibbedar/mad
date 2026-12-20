import '../entities/crop.dart';
import '../entities/crop_lifecycle.dart';

/// Screens and use cases know this contract, never the database behind it.
abstract class CropsRepository {
  /// Active crops, newest sowing first. Emits again after every change.
  Stream<List<Crop>> watchAll();

  /// Reference data by crop type.
  Future<Map<String, CropLifecycle>> lifecycles();

  Future<void> add({required String cropType, required DateTime sowingDate});
  Future<void> updateSowingDate(String id, DateTime sowingDate);
  Future<void> remove(String id);

  /// Undoes [remove].
  Future<void> restore(String id);
}
