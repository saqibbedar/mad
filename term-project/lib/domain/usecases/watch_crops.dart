import '../entities/crop_progress.dart';
import '../repositories/crops_repository.dart';
import 'calculate_crop_progress.dart';

/// All active crops with their stage calculated for today.
class WatchCrops {
  const WatchCrops(this._crops, this._calculate);

  final CropsRepository _crops;
  final CalculateCropProgress _calculate;

  Stream<List<CropProgress>> call() async* {
    final lifecycles = await _crops.lifecycles();
    yield* _crops.watchAll().map(
      (crops) => [
        for (final crop in crops)
          _calculate(crop, lifecycles[crop.cropType] ?? lifecycles['other']!),
      ],
    );
  }
}
