import '../repositories/sync_repository.dart';
import '../services/auth_service.dart';
import '../services/photo_store.dart';

/// Deletes the farmer's account and every record, in the cloud and here.
///
/// The phone comes last: when the cloud cannot be reached, nothing on the
/// phone is lost and the farmer can try again. Nothing may sync meanwhile.
class DeleteAccount {
  const DeleteAccount(this._auth, this._records, this._photos);

  final AuthService _auth;
  final SyncRepository _records;
  final PhotoStore _photos;

  Future<void> call() async {
    // Null when the phone was never online, so there is nothing in the cloud.
    if (_auth.current case final account?) {
      try {
        await _records.deleteCloud(account.uid);
        await _auth.deleteAccount();
      } catch (_) {
        // The account is still there, so its records have to be too.
        await _records.queueAll();
        rethrow;
      }
    }
    await _photos.deleteAll();
    await _records.deleteLocal();
  }
}
