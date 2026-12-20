import 'package:get_it/get_it.dart';

import '../data/local/app_database.dart';
import '../data/repositories/drift_crops_repository.dart';
import '../data/repositories/drift_problems_repository.dart';
import '../data/repositories/drift_profile_repository.dart';
import '../domain/repositories/crops_repository.dart';
import '../domain/repositories/problems_repository.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/usecases/calculate_crop_progress.dart';
import '../domain/usecases/watch_crops.dart';

final getIt = GetIt.instance;

/// The one place that decides which implementation sits behind each contract.
void configureDependencies({AppDatabase? database}) {
  getIt
    ..registerLazySingleton<AppDatabase>(
      () => database ?? AppDatabase(),
      dispose: (db) => db.close(),
    )
    ..registerLazySingleton<CropsRepository>(
      () => DriftCropsRepository(getIt()),
    )
    ..registerLazySingleton<ProblemsRepository>(
      () => DriftProblemsRepository(getIt()),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => DriftProfileRepository(getIt()),
    )
    ..registerLazySingleton(
      () => WatchCrops(getIt(), const CalculateCropProgress()),
    );
}
