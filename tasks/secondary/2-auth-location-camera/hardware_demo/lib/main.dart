import 'package:flutter/material.dart';

import 'biometric_main.dart';
import 'camera_main.dart';
import 'checkin_main.dart';
import 'location_main.dart';

void main() => runApp(const HardwareDemoApp());

class HardwareDemoApp extends StatelessWidget {
  const HardwareDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hardware Demos (Chrome)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DemoLauncherScreen(),
    );
  }
}

class DemoLauncherScreen extends StatelessWidget {
  const DemoLauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final demos = [
      (
        title: '1. Camera & Gallery',
        subtitle: 'image_picker — opens Chrome file chooser',
        icon: Icons.photo_camera,
        screen: const PhotoScreen(),
      ),
      (
        title: '2. GPS Location',
        subtitle: 'geolocator — uses Chrome location permission on localhost',
        icon: Icons.location_on,
        screen: const LocationScreen(),
      ),
      (
        title: '3. Biometric Lock',
        subtitle: 'local_auth — shows unsupported/MissingPluginException in Chrome',
        icon: Icons.fingerprint,
        screen: const LockScreen(),
      ),
      (
        title: '4. Campus Check-in',
        subtitle: 'All three combined — skips biometrics in Chrome',
        icon: Icons.verified_user,
        screen: const CheckInScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Week 13/14 Hardware Demos (Chrome)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: demos.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final demo = demos[index];
              return Card(
                child: ListTile(
                  leading: Icon(demo.icon, size: 32),
                  title: Text(demo.title),
                  subtitle: Text(demo.subtitle),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => demo.screen),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
