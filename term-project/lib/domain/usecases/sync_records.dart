import '../repositories/sync_repository.dart';
import '../services/auth_service.dart';

/// Makes the phone and the cloud equal. Signs in as a guest the first time.
class SyncRecords {
  const SyncRecords(this._auth, this._records);

  final AuthService _auth;
  final SyncRepository _records;

  Future<void> call() async {
    final account = await _auth.signIn();
    await _records.setAccount(account);
    await _records.sync(account.uid);
  }
}
