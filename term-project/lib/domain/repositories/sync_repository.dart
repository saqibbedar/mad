import '../services/auth_service.dart';

/// How many records are waiting for upload, and how many are in the cloud.
typedef SyncCounts = ({int pending, int synced});

abstract class SyncRepository {
  /// Emits again after every change. Deleted records count while they wait.
  Stream<SyncCounts> watchCounts();

  /// Remembers whose records these are. When the account is a different one,
  /// everything on the phone is queued again, so it is copied there too.
  Future<void> setAccount(Account account);

  /// Downloads newer records, then uploads the waiting ones. The newest change
  /// of a record wins. Throws when anything could not be copied.
  Future<void> sync(String uid);

  /// Queues every record for upload again.
  Future<void> queueAll();

  /// Deletes all records of the user from the cloud. They stay on the phone.
  Future<void> deleteCloud(String uid);

  /// Empties the phone, as if the app was just installed.
  Future<void> deleteLocal();
}
