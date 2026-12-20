import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/di.dart';
import 'app/router.dart';
import 'app/theme.dart';
import 'firebase_options.dart';
import 'presentation/cloud_sync_provider.dart';
import 'presentation/providers.dart';
import 'presentation/reminders_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Only reads the settings file, so it also works without internet.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  configureDependencies();
  // Errors are shown with a Retry button, so no silent automatic retries.
  runApp(ProviderScope(retry: (_, _) => null, child: const CropAdvisorApp()));
}

class CropAdvisorApp extends ConsumerWidget {
  const CropAdvisorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(reminderSyncProvider);
    ref.listen(cloudSyncProvider, (_, _) {}); // Runs as long as the app.
    final darkMode = ref.watch(
      profileProvider.select((p) => p.value?.darkModeEnabled ?? false),
    );
    return MaterialApp.router(
      title: 'موسم اور فصل · Crop & Weather Advisor',
      debugShowCheckedModeBanner: false,
      // Urdu also makes the whole layout right-to-left.
      locale: const Locale('ur'),
      supportedLocales: const [Locale('ur')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: appTheme,
      darkTheme: appDarkTheme,
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
