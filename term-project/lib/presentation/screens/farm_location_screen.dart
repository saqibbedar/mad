import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../domain/services/location_service.dart';
import '../catalog.dart';
import '../providers.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/shared_components.dart';
import '../widgets/write_feedback.dart';

class FarmLocationScreen extends ConsumerStatefulWidget {
  const FarmLocationScreen({super.key});

  @override
  ConsumerState<FarmLocationScreen> createState() => _FarmLocationScreenState();
}

class _FarmLocationScreenState extends ConsumerState<FarmLocationScreen> {
  bool _locating = false;

  // First run continues to Home. Opened from Settings, it returns there.
  void _finish() => context.canPop() ? context.pop() : context.go('/');

  Future<void> _useGps() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _locating = true);
    LocationFailureReason? failure;
    var saved = false;
    try {
      final here = await ref.read(locationServiceProvider).current();
      saved = await tryWrite(
        messenger,
        () => ref
            .read(profileRepositoryProvider)
            .saveGpsLocation(lat: here.lat, lng: here.lng),
      );
    } on LocationFailure catch (e) {
      failure = e.reason;
    } on Exception catch (e) {
      debugPrint('GPS failed: $e');
      failure = LocationFailureReason.notFound;
    }
    if (!mounted) return;
    setState(() => _locating = false);
    if (saved) {
      final farm = await ref.read(profileRepositoryProvider).get();
      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('مقام محفوظ ہو گیا: ${farm.placeName}')),
        );
      return _finish();
    }
    if (failure != null) {
      _explain(messenger, failure);
      await _pickDistrict(); // There is always a way on without GPS.
    }
  }

  void _explain(
    ScaffoldMessengerState messenger,
    LocationFailureReason reason,
  ) {
    final location = ref.read(locationServiceProvider);
    final canFix =
        reason == LocationFailureReason.gpsOff ||
        reason == LocationFailureReason.deniedForever;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          content: Text(switch (reason) {
            LocationFailureReason.gpsOff => 'جی پی ایس بند ہے، ضلع منتخب کریں',
            LocationFailureReason.notFound => 'مقام نہیں ملا، ضلع منتخب کریں',
            LocationFailureReason.denied ||
            LocationFailureReason.deniedForever =>
              'مقام کی اجازت نہیں ملی، ضلع منتخب کریں',
          }),
          action: canFix
              ? SnackBarAction(
                  label: 'ترتیبات',
                  onPressed: () => location.openSettings(reason),
                )
              : null,
        ),
      );
  }

  Future<void> _pickDistrict() async {
    final picked = await context.push<bool>('/districts');
    if (picked == true && mounted) _finish();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final profile = ref.watch(profileProvider).value;
    final pinned = profile != null && profile.hasLocation;

    return Scaffold(
      appBar: AppBar(title: const Text('اپنا کھیت منتخب کریں')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.all(Gap.m),
          children: [
            ImagePlaceholder(
              icon: Icons.location_on_outlined,
              label: pinned ? profile.placeName : 'ابھی مقام محفوظ نہیں',
              sublabel: pinned
                  ? '${profile.lat!.toStringAsFixed(4)}, '
                        '${profile.lng!.toStringAsFixed(4)}'
                  : null,
              height: 240,
            ),
            const SizedBox(height: Gap.l),
            PrimaryButton(
              label: _locating ? 'مقام تلاش ہو رہا ہے…' : 'میرا کھیت یہیں ہے',
              icon: Icons.my_location,
              onPressed: _locating ? null : _useGps,
            ),
            const SizedBox(height: Gap.s),
            Text(
              'use my GPS location',
              textAlign: TextAlign.center,
              style: muted,
            ),
            const SizedBox(height: Gap.m),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Gap.s),
                  child: Text('یا', style: muted),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: Gap.m),
            OutlinedButton.icon(
              onPressed: _locating ? null : _pickDistrict,
              icon: const Icon(Icons.list_alt),
              label: const Text('ضلع منتخب کریں · Pick district'),
            ),
          ],
        ),
      ),
    );
  }
}
