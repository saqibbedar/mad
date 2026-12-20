import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/services/location_service.dart';
import '../catalog.dart';
import '../providers.dart';
import 'write_feedback.dart';

/// Moves the farm to where the phone is. Shared by the screens that offer it.
mixin GpsFarm<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  bool locating = false;

  /// Asks for permission when needed. Says what went wrong, or the name of the
  /// place. True when the farm was saved.
  Future<bool> saveGpsFarm() async {
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(profileRepositoryProvider);
    setState(() => locating = true);
    try {
      final here = await ref.read(locationServiceProvider).current();
      // The farmer left the screen while the phone was searching.
      if (!mounted) return false;
      final saved = await tryWrite(
        messenger,
        () => repository.saveGpsLocation(lat: here.lat, lng: here.lng),
      );
      if (!saved) return false;
      final farm = await repository.get();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('مقام محفوظ ہو گیا: ${farm.placeName}')),
        );
      return true;
    } on LocationFailure catch (e) {
      _explain(messenger, e.reason);
    } on Exception catch (e) {
      debugPrint('GPS failed: $e');
      _explain(messenger, LocationFailureReason.notFound);
    } finally {
      if (mounted) setState(() => locating = false);
    }
    return false;
  }

  void _explain(
    ScaffoldMessengerState messenger,
    LocationFailureReason reason,
  ) {
    if (!mounted) return;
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
}
