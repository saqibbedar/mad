import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';

class CameraFailure implements Exception {
  const CameraFailure({required this.denied});

  /// True when the user refused permission, false when there is no camera or
  /// it does not work.
  final bool denied;
}

/// The rear camera. One object can be opened and closed again.
abstract class FieldCamera {
  /// Asks for permission when needed. Throws [CameraFailure].
  Future<void> open();

  /// Only after [open].
  Widget preview();

  /// Returns the path of a temporary file. Throws [CameraFailure].
  Future<String> takePhoto();

  Future<void> close();
}

class PluginCamera implements FieldCamera {
  CameraController? _controller;

  @override
  Future<void> open() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw const CameraFailure(denied: false);
      final rear = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        rear,
        ResolutionPreset.veryHigh,
        enableAudio: false,
      );
      _controller = controller;
      await controller.initialize();
      await controller.setFlashMode(FlashMode.off);
    } on CameraException catch (e) {
      await close();
      throw CameraFailure(denied: e.code.startsWith('CameraAccess'));
    }
  }

  @override
  Widget preview() => CameraPreview(_controller!);

  @override
  Future<String> takePhoto() async {
    try {
      return (await _controller!.takePicture()).path;
    } on CameraException {
      throw const CameraFailure(denied: false);
    }
  }

  @override
  Future<void> close() async {
    final controller = _controller;
    _controller = null;
    await controller?.dispose();
  }
}
