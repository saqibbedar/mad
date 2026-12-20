import 'dart:async';

import 'package:crop_and_weather_advisor/data/remote/cloud_store.dart';
import 'package:crop_and_weather_advisor/domain/services/auth_service.dart';
import 'package:crop_and_weather_advisor/domain/services/network_monitor.dart';

/// Offline until [connect] is called, so nothing syncs by accident.
class FakeNetwork implements NetworkMonitor {
  final _changes = StreamController<bool>.broadcast();

  void connect() => _changes.add(true);

  @override
  Stream<bool> get online => _changes.stream;
}

class FakeCloud implements CloudStore {
  final documents = <String, CloudData>{};
  bool reachable = true;

  /// Paths the security rules refuse.
  final refused = <String>{};

  /// Runs in the middle of an upload.
  Future<void> Function()? duringWrite;

  @override
  Future<CloudData?> read(String path) async {
    if (!reachable) throw Exception('offline');
    return documents[path];
  }

  @override
  Future<Map<String, CloudData>> readAll(String path) async {
    if (!reachable) throw Exception('offline');
    return {
      for (final MapEntry(:key, :value) in documents.entries)
        if (key.startsWith('$path/')) key.substring(path.length + 1): value,
    };
  }

  @override
  Future<void> delete(String path) async {
    if (!reachable || refused.contains(path)) throw Exception('refused');
    documents.remove(path);
  }

  @override
  Future<void> write(String path, CloudData data) async {
    if (!reachable || refused.contains(path)) throw Exception('refused');
    await duringWrite?.call();
    documents[path] = data;
  }
}

class FakeAuth implements AuthService {
  Account? account;

  /// What the next link attempt fails with.
  AuthFailureReason? failure;

  /// What [confirmOwner] fails with.
  AuthFailureReason? ownerFailure;
  bool deleted = false;

  @override
  Account? get current => account;

  @override
  Future<void> confirmOwner() async {
    if (ownerFailure case final reason?) throw AuthFailure(reason);
  }

  @override
  Future<void> deleteAccount() async {
    deleted = true;
    account = null;
  }

  @override
  Future<Account> signIn() async =>
      account ??= const Account(uid: 'guest', isGuest: true);

  Future<Account> _link(String contact) async {
    if (failure case final reason?) throw AuthFailure(reason);
    final uid = (await signIn()).uid;
    return account = Account(
      uid: uid,
      isGuest: false,
      contact: contact,
      name: 'Test Farmer',
    );
  }

  @override
  Future<Account> linkGoogle() => _link('farmer@example.com');

  @override
  Future<Account> openExisting() async => account = const Account(
    uid: 'existing',
    isGuest: false,
    contact: 'farmer@example.com',
  );
}
