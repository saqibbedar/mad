import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/repositories/profile_repository.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/add_crop_screen.dart';
import '../presentation/screens/camera_capture_screen.dart';
import '../presentation/screens/crop_detail_screen.dart';
import '../presentation/screens/district_picker_screen.dart';
import '../presentation/screens/farm_location_screen.dart';
import '../presentation/screens/forecast_screen.dart';
import '../presentation/screens/my_crops_screen.dart';
import '../presentation/screens/problem_detail_screen.dart';
import '../presentation/screens/problem_log_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/tag_problem_screen.dart';
import 'di.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = createRouter();
  ref.onDispose(router.dispose);
  return router;
});

/// Screens that work before a farm location has been saved.
const _setupRoutes = {'/splash', '/location', '/districts'};

/// Sends anyone without a saved farm back to the start.
Future<String?> _requireFarm(GoRouterState state) async {
  if (_setupRoutes.contains(state.matchedLocation)) return null;
  try {
    final profile = await getIt<ProfileRepository>().get();
    return profile.hasLocation ? null : '/splash';
  } catch (_) {
    return '/splash'; // It shows the error and a Retry button.
  }
}

GoRouter createRouter() => GoRouter(
  initialLocation: '/splash',
  redirect: (_, state) => _requireFarm(state),
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/location',
      builder: (context, state) => const FarmLocationScreen(),
    ),
    GoRoute(
      path: '/districts',
      builder: (context, state) => const DistrictPickerScreen(),
    ),
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/forecast',
      builder: (context, state) => const ForecastScreen(),
    ),
    GoRoute(path: '/crops', builder: (context, state) => const MyCropsScreen()),
    GoRoute(
      path: '/crops/add',
      builder: (context, state) => const AddCropScreen(),
    ),
    GoRoute(
      path: '/crops/:id',
      builder: (context, state) =>
          CropDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/camera',
      builder: (context, state) => const CameraCaptureScreen(),
    ),
    GoRoute(
      path: '/problems/tag',
      builder: (context, state) =>
          TagProblemScreen(photoPath: state.extra as String?),
    ),
    GoRoute(
      path: '/problems',
      builder: (context, state) => const ProblemLogScreen(),
    ),
    GoRoute(
      path: '/problems/:id',
      builder: (context, state) =>
          ProblemDetailScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
