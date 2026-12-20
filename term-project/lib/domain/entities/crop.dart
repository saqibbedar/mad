import 'sync_status.dart';

/// A sown crop. Only the sowing date is stored: the stage is always calculated.
class Crop {
  const Crop({
    required this.id,
    required this.cropType,
    required this.sowingDate,
    required this.updatedAt,
    this.cropName,
    this.syncStatus = SyncStatus.pending,
  });

  final String id;

  /// Catalogue id, for example `wheat`.
  final String cropType;

  /// The farmer's own name for a crop of type `other`.
  final String? cropName;
  final DateTime sowingDate;
  final DateTime updatedAt;
  final SyncStatus syncStatus;
}
