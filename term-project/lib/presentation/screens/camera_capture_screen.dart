import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../widgets/screen_body.dart';

class CameraCaptureScreen extends StatelessWidget {
  const CameraCaptureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black87,
      body: ScreenBody(
        child: Padding(
          padding: const EdgeInsets.all(Gap.l),
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: IconButton.filledTonal(
                  onPressed: () =>
                      context.canPop() ? context.pop() : context.go('/'),
                  tooltip: 'بند کریں',
                  icon: const Icon(Icons.close),
                ),
              ),
              const Spacer(),
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white54, width: 2),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.center_focus_weak,
                      size: 56,
                      color: Colors.white70,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'live viewfinder\n(rear camera)',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'متاثرہ پتے یا کیڑے کی تصویر لیں',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'photograph the affected leaf, stem, pest or soil',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
              ),
              const Spacer(),
              Semantics(
                button: true,
                label: 'تصویر لیں',
                child: GestureDetector(
                  key: const Key('camera_shutter_button'),
                  onTap: () => context.push('/problems/tag'),
                  child: Container(
                    width: 76,
                    height: 76,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Gap.m),
              Text(
                'no filters, no gallery, no flash menu — one shutter only',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
