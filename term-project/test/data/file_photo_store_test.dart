import 'dart:io';
import 'dart:math';

import 'package:crop_and_weather_advisor/data/device/file_photo_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

void main() {
  late Directory dir;
  late FilePhotoStore store;
  setUp(() async {
    dir = await Directory.systemTemp.createTemp('photo_store_test');
    store = FilePhotoStore(root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  // Random noise is the hardest thing to compress.
  File noise(int width, int height, {int? orientation}) {
    final random = Random(1);
    final photo = img.Image(width: width, height: height);
    for (final p in photo) {
      p.setRgb(random.nextInt(256), random.nextInt(256), random.nextInt(256));
    }
    if (orientation != null) photo.exif.imageIfd.orientation = orientation;
    return File('${dir.path}/camera.jpg')
      ..writeAsBytesSync(img.encodeJpg(photo, quality: 95));
  }

  test('a large photo is stored below 500 KB, the right way up', () async {
    // Orientation 6: the sensor image must be turned by 90 degrees.
    final source = noise(1600, 1200, orientation: 6);
    expect(source.lengthSync(), greaterThan(FilePhotoStore.maxBytes));

    final saved = File(await store.save(source.path));
    expect(saved.lengthSync(), lessThanOrEqualTo(FilePhotoStore.maxBytes));
    final photo = img.decodeJpg(saved.readAsBytesSync())!;
    expect(photo.height, greaterThan(photo.width));
    expect(source.existsSync(), isTrue);
  });

  test('a small photo is kept exactly as it is', () async {
    final source = noise(200, 100);
    final saved = File(await store.save(source.path));
    expect(saved.readAsBytesSync(), source.readAsBytesSync());
  });

  test('delete removes the file and accepts a missing one', () async {
    final path = await store.save(noise(20, 20).path);
    await store.delete(path);
    expect(File(path).existsSync(), isFalse);
    await store.delete(path);
  });

  test('deleteAll removes every photo, and accepts none', () async {
    await store.deleteAll();
    final path = await store.save(noise(20, 20).path);
    await store.deleteAll();
    expect(File(path).existsSync(), isFalse);
    await store.save(noise(20, 20).path); // Still works afterwards.
  });
}
