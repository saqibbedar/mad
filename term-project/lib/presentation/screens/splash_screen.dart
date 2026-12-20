import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../providers.dart';
import '../widgets/async_body.dart';
import '../widgets/screen_body.dart';

/// Reads the saved farm, then opens Home or the first-run location screen.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _openFirstScreen();
  }

  Future<void> _openFirstScreen() async {
    try {
      final profile = await ref.read(profileRepositoryProvider).get();
      if (mounted) context.go(profile.hasLocation ? '/' : '/location');
    } catch (e) {
      debugPrint('Could not read the profile: $e');
      if (mounted) setState(() => _failed = true);
    }
  }

  void _retry() {
    setState(() => _failed = false);
    _openFirstScreen();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: ScreenBody(
        child: _failed
            ? LoadError(onRetry: _retry)
            : Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Gap.l),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 56,
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.wb_sunny_outlined,
                          size: 56,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: Gap.l),
                      Text(
                        'موسم اور فصل',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: Gap.s),
                      Text(
                        'Crop & Weather Advisor',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: Gap.l),
                      const CircularProgressIndicator(),
                      const SizedBox(height: Gap.m),
                      Text('انتظار کریں…', style: theme.textTheme.titleSmall),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
