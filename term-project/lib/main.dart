import 'package:flutter/material.dart';

import 'app/router.dart';
import 'app/theme.dart';

void main() => runApp(const CropAdvisorApp());

class CropAdvisorApp extends StatelessWidget {
  const CropAdvisorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'موسم اور فصل · Crop & Weather Advisor',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      darkTheme: appDarkTheme,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
