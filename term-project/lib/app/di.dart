import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../data/local/app_database.dart';
import '../data/remote/open_meteo_api.dart';
import '../data/repositories/cached_weather_repository.dart';
import '../data/repositories/drift_crops_repository.dart';
import '../data/repositories/drift_problems_repository.dart';
import '../data/repositories/drift_profile_repository.dart';
import '../domain/repositories/crops_repository.dart';
import '../domain/repositories/problems_repository.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/repositories/weather_repository.dart';
import '../domain/usecases/calculate_crop_progress.dart';
import '../domain/usecases/log_problem.dart';
import '../domain/usecases/watch_crops.dart';

final getIt = GetIt.instance;

/// The one place that decides which implementation sits behind each contract.
void configureDependencies({AppDatabase? database, http.Client? httpClient}) {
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
    ..registerLazySingleton<http.Client>(
      () => httpClient ?? http.Client(),
      dispose: (client) => client.close(),
    )
    ..registerLazySingleton<WeatherRepository>(
      () => CachedWeatherRepository(getIt(), OpenMeteoApi(getIt())),
    )
    ..registerLazySingleton(
      () => WatchCrops(getIt(), const CalculateCropProgress()),
    )
    ..registerLazySingleton(() => LogProblem(getIt(), getIt(), getIt()));
}
