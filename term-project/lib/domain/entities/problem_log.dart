import 'sync_status.dart';

/// Weather copied into a log on the day it was made. It never changes later.
class WeatherSnapshot {
  const WeatherSnapshot({
    required this.tempC,
    required this.rainMm,
    required this.windKmh,
    this.humidityPct,
  });

  final double tempC;

  /// Null when the saved forecast was too old to know it.
  final int? humidityPct;
  final double rainMm;
  final double windKmh;
}

/// A field problem logged by the farmer.
class ProblemLog {
  const ProblemLog({
    required this.id,
    required this.category,
    required this.loggedAt,
    required this.updatedAt,
    this.cropId,
    this.cropType,
    this.cropName,
    this.note,
    this.photoPath,
    this.remoteUrl,
    this.weather,
    this.syncStatus = SyncStatus.pending,
  });

  final String id;

  /// Catalogue id, for example `yellow_leaves`.
  final String category;
  final DateTime loggedAt;
  final DateTime updatedAt;
  final String? cropId;

  /// Type and name are kept next to [cropId], so the log still reads well if
  /// the crop is deleted.
  final String? cropType;
  final String? cropName;
  final String? note;
  final String? photoPath;
  final String? remoteUrl;

  /// Null when no weather was cached at the time of logging.
  final WeatherSnapshot? weather;
  final SyncStatus syncStatus;
}
