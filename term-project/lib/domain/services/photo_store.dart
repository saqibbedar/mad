abstract class PhotoStore {
  /// Copies a photo into the app's own storage, at most 500 KB, and returns
  /// the new path. The original is left alone.
  Future<String> save(String sourcePath);

  /// Does nothing when the file is already gone.
  Future<void> delete(String path);

  /// Deletes every stored photo.
  Future<void> deleteAll();
}
