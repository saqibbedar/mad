import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/di.dart';
import '../domain/entities/crop_progress.dart';
import '../domain/entities/problem_log.dart';
import '../domain/entities/region.dart';
import '../domain/entities/user_profile.dart';
import '../domain/repositories/crops_repository.dart';
import '../domain/repositories/problems_repository.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/usecases/log_problem.dart';
import '../domain/usecases/watch_crops.dart';

// Event handlers write through these.
final cropsRepositoryProvider = Provider<CropsRepository>((_) => getIt());
final problemsRepositoryProvider = Provider<ProblemsRepository>((_) => getIt());
final profileRepositoryProvider = Provider<ProfileRepository>((_) => getIt());
final logProblemProvider = Provider<LogProblem>((_) => getIt());

// Screens read these. Each one emits again after every database change.
final cropsProvider = StreamProvider<List<CropProgress>>(
  (_) => getIt<WatchCrops>()(),
);
final problemsProvider = StreamProvider<List<ProblemLog>>(
  (ref) => ref.watch(problemsRepositoryProvider).watchAll(),
);
final profileProvider = StreamProvider<UserProfile>(
  (ref) => ref.watch(profileRepositoryProvider).watch(),
);
final regionsProvider = FutureProvider<List<Region>>(
  (ref) => ref.watch(profileRepositoryProvider).regions(),
);
