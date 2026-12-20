import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/services/location_service.dart';
import '../camera/field_camera.dart';
import '../providers.dart';
import '../widgets/screen_body.dart';

enum _Status { opening, ready, denied, broken }

/// Takes one photo and passes its path on to Tag Problem.
class CameraCaptureScreen extends ConsumerStatefulWidget {
  const CameraCaptureScreen({super.key});

  @override
  ConsumerState<CameraCaptureScreen> createState() =>
      _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends ConsumerState<CameraCaptureScreen> {
  late final FieldCamera _camera;
  late final AppLifecycleListener _lifecycle;
  var _status = _Status.opening;
  bool _busy = false;

  // Set when we closed the camera ourselves or sent the user to Settings.
  // Reopening on every resume would ask again right after a refusal.
  bool _reopenOnResume = false;

  @override
  void initState() {
    super.initState();
    _camera = ref.read(cameraFactoryProvider)();
    _lifecycle = AppLifecycleListener(onInactive: _pause, onResume: _resume);
    _open();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _camera.close();
    super.dispose();
  }

  Future<void> _open() async {
    setState(() => _status = _Status.opening);
    _Status result;
    try {
      await _camera.open();
      result = _Status.ready;
    } on CameraFailure catch (e) {
      result = e.denied ? _Status.denied : _Status.broken;
    } on Exception catch (e) {
      debugPrint('Camera failed: $e');
      result = _Status.broken;
    }
    if (mounted) {
      setState(() => _status = result);
    } else {
      await _camera.close(); // The user left while it was opening.
    }
  }

  // Other apps need the camera while this one is in the background.
  void _pause() {
    if (_status != _Status.ready || _busy) return;
    _reopenOnResume = true;
    setState(() => _status = _Status.opening);
    _camera.close();
  }

  void _resume() {
    if (!_reopenOnResume) return;
    _reopenOnResume = false;
    _open();
  }

  Future<void> _shoot() async {
    if (_busy) return;
    setState(() => _busy = true);
    String? path;
    try {
      path = await _camera.takePhoto();
    } on CameraFailure {
      // Reported below.
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (path == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تصویر نہیں بنی، دوبارہ کوشش کریں')),
      );
      return;
    }
    await _tag(path);
  }

  Future<void> _tag(String? photoPath) async {
    final wasReady = _status == _Status.ready;
    if (wasReady) {
      setState(() => _status = _Status.opening);
      await _camera.close();
      if (!mounted) return;
    }
    await context.push('/problems/tag', extra: photoPath);
    // Back without saving: ready for another photo.
    if (wasReady && mounted) await _open();
  }

  void _openSettings() {
    _reopenOnResume = true;
    ref
        .read(locationServiceProvider)
        .openSettings(LocationFailureReason.deniedForever);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ready = _status == _Status.ready;
    return Scaffold(
      backgroundColor: Colors.black,
      body: ScreenBody(
        child: Padding(
          padding: const EdgeInsets.all(Gap.m),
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
              const SizedBox(height: Gap.s),
              Expanded(
                child: Center(
                  child: switch (_status) {
                    _Status.opening => const CircularProgressIndicator(),
                    _Status.ready => ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: _camera.preview(),
                    ),
                    _Status.denied => _NoCamera(
                      message: 'کیمرے کی اجازت نہیں ملی',
                      onSkip: () => _tag(null),
                      onOpenSettings: _openSettings,
                    ),
                    _Status.broken => _NoCamera(
                      message: 'کیمرہ دستیاب نہیں',
                      onSkip: () => _tag(null),
                    ),
                  },
                ),
              ),
              if (ready) ...[
                const SizedBox(height: Gap.m),
                Text(
                  'متاثرہ پتے یا کیڑے کی تصویر لیں',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: Gap.m),
                _Shutter(onTap: _busy ? null : _shoot),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Shutter extends StatelessWidget {
  const _Shutter({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: onTap != null,
    label: 'تصویر لیں',
    child: GestureDetector(
      key: const Key('camera_shutter_button'),
      onTap: onTap,
      child: Container(
        width: 76,
        height: 76,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: onTap == null ? Colors.white38 : Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    ),
  );
}

/// A refused or missing camera must not stop the farmer logging the problem.
class _NoCamera extends StatelessWidget {
  const _NoCamera({
    required this.message,
    required this.onSkip,
    this.onOpenSettings,
  });

  final String message;
  final VoidCallback onSkip;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      children: [
        const Icon(
          Icons.no_photography_outlined,
          size: 56,
          color: Colors.white70,
        ),
        const SizedBox(height: Gap.m),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: Colors.white),
        ),
        const SizedBox(height: Gap.l),
        FilledButton(
          onPressed: onSkip,
          child: const Text('تصویر کے بغیر جاری رکھیں'),
        ),
        if (onOpenSettings != null) ...[
          const SizedBox(height: Gap.s),
          TextButton(
            onPressed: onOpenSettings,
            child: const Text('فون کی ترتیبات کھولیں'),
          ),
        ],
      ],
    ),
  );
}
