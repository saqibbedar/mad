import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/di.dart';
import '../domain/repositories/sync_repository.dart';
import '../domain/services/network_monitor.dart';
import '../domain/usecases/sync_records.dart';

final syncCountsProvider = StreamProvider<SyncCounts>(
  (_) => getIt<SyncRepository>().watchCounts(),
);

/// Copies records to the cloud in the background: when the phone comes online,
/// after a change, and when the app is opened again. True while it is copying.
///
/// Nothing waits for it, so every screen works the same without internet.
final cloudSyncProvider = NotifierProvider<CloudSync, bool>(CloudSync.new);

class CloudSync extends Notifier<bool> {
  /// Long enough to collect a delete and its undo in one upload.
  static const _pause = Duration(seconds: 2);

  bool _online = false;
  Timer? _timer;
  Future<bool>? _running;
  bool _paused = false;

  @override
  bool build() {
    final network = getIt<NetworkMonitor>().online.listen((online) {
      _online = online;
      _schedule();
    });
    final lifecycle = AppLifecycleListener(onResume: _schedule);
    ref.listen(syncCountsProvider, (before, now) {
      final waiting = now.value?.pending ?? 0;
      if (waiting > (before?.value?.pending ?? 0)) _schedule();
    });
    ref.onDispose(() {
      network.cancel();
      lifecycle.dispose();
      _timer?.cancel();
    });
    return false;
  }

  void _schedule() {
    _timer?.cancel();
    if (_online && !_paused) _timer = Timer(_pause, syncNow);
  }

  /// False when something could not be copied. It stays in the queue.
  Future<bool> syncNow() async {
    if (_paused) return false;
    return _running ??= _sync().whenComplete(() => _running = null);
  }

  /// Runs [action] while nothing is being copied.
  Future<void> pauseDuring(Future<void> Function() action) async {
    _paused = true;
    try {
      await _running;
      await action();
    } finally {
      _paused = false;
      _schedule();
    }
  }

  Future<void> finishRunning() async => _running;

  Future<bool> _sync() async {
    state = true;
    var done = false;
    try {
      await getIt<SyncRecords>()();
      done = true;
    } catch (e) {
      debugPrint('Sync failed: $e');
    }
    if (!ref.mounted) return done;
    state = false;
    // Something changed while it was being uploaded.
    final waiting = ref.read(syncCountsProvider).value?.pending ?? 0;
    if (done && waiting > 0) _schedule();
    return done;
  }
}
