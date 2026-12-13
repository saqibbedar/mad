import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: ScreenBody(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Gap.l),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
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
                Text(
                  'انتظار کریں...',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: Gap.s),
                Text(
                  'signing in anonymously',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Gap.l),
                PrimaryButton(
                  label: 'شروع کریں · Get Started',
                  icon: Icons.arrow_forward,
                  onPressed: () => context.go('/location'),
                ),
                const SizedBox(height: Gap.s),
                TextButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Returning user? Go to Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
