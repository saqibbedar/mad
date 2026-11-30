import 'package:go_router/go_router.dart';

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

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/location',
      builder: (context, state) => const FarmLocationScreen(),
    ),
    GoRoute(
      path: '/districts',
      builder: (context, state) => const DistrictPickerScreen(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/forecast',
      builder: (context, state) => const ForecastScreen(),
    ),
    GoRoute(
      path: '/crops',
      builder: (context, state) => const MyCropsScreen(),
    ),
    GoRoute(
      path: '/crops/add',
      builder: (context, state) => const AddCropScreen(),
    ),
    GoRoute(
      path: '/crops/:id',
      builder: (context, state) => CropDetailScreen(
        id: int.tryParse(state.pathParameters['id'] ?? '1') ?? 1,
      ),
    ),
    GoRoute(
      path: '/camera',
      builder: (context, state) => const CameraCaptureScreen(),
    ),
    GoRoute(
      path: '/problems/tag',
      builder: (context, state) => const TagProblemScreen(),
    ),
    GoRoute(
      path: '/problems',
      builder: (context, state) => const ProblemLogScreen(),
    ),
    GoRoute(
      path: '/problems/:id',
      builder: (context, state) => ProblemDetailScreen(
        id: int.tryParse(state.pathParameters['id'] ?? '1') ?? 1,
      ),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
