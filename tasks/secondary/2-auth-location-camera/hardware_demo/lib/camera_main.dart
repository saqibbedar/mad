// Week 14, demo 1: camera and gallery with image_picker.
// Edge: the buttons open a file chooser.  Android/iOS: the real camera.
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const MaterialApp(home: PhotoScreen()));

class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key});

  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  final _picker = ImagePicker();
  Uint8List? _photo; // the picture, as bytes
  String _message = 'No photo yet';

  Future<void> _take(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 800,
        imageQuality: 80,
      );
      if (file == null) {
        setState(() => _message = 'You cancelled');
        return;
      }
      final bytes = await file.readAsBytes();
      setState(() {
        _photo = bytes;
        _message = 'Picked: ${file.name}';
      });
    } catch (e) {
      setState(() => _message = 'Could not get a photo: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Camera and Gallery')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_photo != null)
              Image.memory(_photo!, height: 300)
            else
              const Icon(Icons.photo, size: 150, color: Colors.grey),
            const SizedBox(height: 16),
            Text(_message, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _take(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Camera'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _take(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
