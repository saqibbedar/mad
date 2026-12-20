import 'package:cloud_firestore/cloud_firestore.dart';

import 'cloud_store.dart';

class FirestoreCloudStore implements CloudStore {
  FirestoreCloudStore() {
    // SQLite already keeps everything offline; a second copy could disagree.
    _store.settings = const Settings(persistenceEnabled: false);
  }

  final _store = FirebaseFirestore.instance;

  /// Firestore itself waits for a connection without an end.
  static const _timeLimit = Duration(seconds: 15);
  static const _fromServer = GetOptions(source: Source.server);

  @override
  Future<CloudData?> read(String path) async {
    final doc = await _store.doc(path).get(_fromServer).timeout(_timeLimit);
    final data = doc.data();
    return data == null ? null : _withDates(data);
  }

  @override
  Future<Map<String, CloudData>> readAll(String path) async {
    final result = await _store
        .collection(path)
        .get(_fromServer)
        .timeout(_timeLimit);
    return {for (final doc in result.docs) doc.id: _withDates(doc.data())};
  }

  @override
  Future<void> write(String path, CloudData data) =>
      _store.doc(path).set(data).timeout(_timeLimit);

  @override
  Future<void> delete(String path) =>
      _store.doc(path).delete().timeout(_timeLimit);

  CloudData _withDates(Map<String, dynamic> data) => {
    for (final MapEntry(:key, :value) in data.entries)
      key: value is Timestamp ? value.toDate() : value,
  };
}
