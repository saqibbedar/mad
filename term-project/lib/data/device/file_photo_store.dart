import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../domain/services/photo_store.dart';

class FilePhotoStore implements PhotoStore {
  FilePhotoStore({Future<Directory> Function()? root})
    : _root = root ?? getApplicationDocumentsDirectory;

  static const maxBytes = 500 * 1000;

  final Future<Directory> Function() _root;

  Future<Directory> _folder() async =>
      Directory('${(await _root()).path}/problem_photos');

  @override
  Future<String> save(String sourcePath) async {
    final folder = await _folder();
    await folder.create(recursive: true);
    final original = await File(sourcePath).readAsBytes();
    // Decoding a photo is slow, so it must not block the screen.
    final bytes = original.length <= maxBytes
        ? original
        : await Isolate.run(() => compressPhoto(original, maxBytes));
    final file = File('${folder.path}/${const Uuid().v4()}.jpg');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  @override
  Future<void> delete(String path) async {
    try {
      await File(path).delete();
    } on PathNotFoundException {
      // Already gone.
    }
  }

  @override
  Future<void> deleteAll() async {
    final folder = await _folder();
    if (await folder.exists()) await folder.delete(recursive: true);
  }
}

/// Re-encodes a photo as JPEG, smaller and smaller until it fits.
Uint8List compressPhoto(Uint8List original, int maxBytes) {
  final decoded = img.decodeImage(original);
  if (decoded == null) throw const FormatException('Not a photo');
  // Applies the camera's rotation, which the new file would otherwise lose.
  var photo = img.bakeOrientation(decoded);
  for (var longest = 1600; ; longest = longest * 3 ~/ 4) {
    if (photo.width > longest || photo.height > longest) {
      photo = photo.width >= photo.height
          ? img.copyResize(photo, width: longest)
          : img.copyResize(photo, height: longest);
    }
    for (final quality in const [85, 70, 55]) {
      final bytes = img.encodeJpg(photo, quality: quality);
      if (bytes.length <= maxBytes || longest < 200) return bytes;
    }
  }
}
