import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../data/device/connectivity_network_monitor.dart';
import '../data/device/file_photo_store.dart';
import '../data/device/geolocator_location_service.dart';
import '../data/device/local_reminder_service.dart';
import '../data/device/url_phone_dialler.dart';
import '../data/local/app_database.dart';
import '../data/remote/firebase_auth_service.dart';
import '../data/remote/firestore_cloud_store.dart';
import '../data/remote/open_meteo_api.dart';
import '../data/repositories/cached_weather_repository.dart';
import '../data/repositories/cloud_sync_repository.dart';
import '../data/repositories/drift_crops_repository.dart';
import '../data/repositories/drift_problems_repository.dart';
import '../data/repositories/drift_profile_repository.dart';
import '../domain/repositories/crops_repository.dart';
import '../domain/repositories/problems_repository.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/repositories/sync_repository.dart';
import '../domain/repositories/weather_repository.dart';
import '../domain/services/auth_service.dart';
import '../domain/services/location_service.dart';
import '../domain/services/network_monitor.dart';
import '../domain/services/phone_dialler.dart';
import '../domain/services/photo_store.dart';
import '../domain/services/reminder_service.dart';
import '../domain/usecases/calculate_crop_progress.dart';
import '../domain/usecases/delete_account.dart';
import '../domain/usecases/log_problem.dart';
import '../domain/usecases/sync_records.dart';
import '../domain/usecases/watch_crops.dart';
import '../presentation/camera/field_camera.dart';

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
    ..registerLazySingleton<AuthService>(FirebaseAuthService.new)
    ..registerLazySingleton<NetworkMonitor>(ConnectivityNetworkMonitor.new)
    ..registerLazySingleton<SyncRepository>(
      () => CloudSyncRepository(getIt(), FirestoreCloudStore()),
    )
    ..registerLazySingleton(() => SyncRecords(getIt(), getIt()))
    ..registerLazySingleton(() => DeleteAccount(getIt(), getIt(), getIt()))
    ..registerLazySingleton<LocationService>(GeolocatorLocationService.new)
    ..registerLazySingleton<PhotoStore>(FilePhotoStore.new)
    ..registerLazySingleton<ReminderService>(LocalReminderService.new)
    ..registerLazySingleton<PhoneDialler>(UrlPhoneDialler.new)
    ..registerFactory<FieldCamera>(PluginCamera.new)
    ..registerLazySingleton<WeatherRepository>(
      () => CachedWeatherRepository(getIt(), OpenMeteoApi(getIt())),
    )
    ..registerLazySingleton(
      () => WatchCrops(getIt(), const CalculateCropProgress()),
    )
    ..registerLazySingleton(
      () => LogProblem(getIt(), getIt(), getIt(), getIt()),
    );
}
