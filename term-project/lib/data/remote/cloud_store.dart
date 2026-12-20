typedef CloudData = Map<String, Object?>;

/// Documents in the cloud. Dates go in and come out as [DateTime].
abstract class CloudStore {
  Future<CloudData?> read(String path);

  /// All documents of a collection by id.
  Future<Map<String, CloudData>> readAll(String path);

  Future<void> write(String path, CloudData data);

  /// Does nothing when there is no such document.
  Future<void> delete(String path);
}
