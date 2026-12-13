// Week 14, demo 4: all three together: a campus check-in.
// Who are you (biometrics) -> Where are you (GPS) -> Proof (selfie).
// In Edge the biometric step is skipped, the others work.
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // MissingPluginException
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:local_auth/local_auth.dart';

void main() => runApp(const MaterialApp(home: CheckInScreen()));

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _auth = LocalAuthentication();
  final _picker = ImagePicker();
  final List<String> _log = [];
  Uint8List? _selfie;

  void _add(String line) => setState(() => _log.add(line));

  // true = confirmed, false = not recognised, null = no biometrics here
  Future<bool?> _confirmIdentity() async {
    try {
      if (!await _auth.isDeviceSupported()) return null;
      return await _auth.authenticate(localizedReason: 'Confirm it is you');
    } on MissingPluginException {
      return null; // for example Edge
    }
  }

  Future<Position> _position() async {
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      throw Exception('No location permission');
    }
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  Future<Uint8List> _takeSelfie() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );
    if (photo == null) throw Exception('No selfie taken');
    return photo.readAsBytes();
  }

  Future<void> _checkIn() async {
    setState(() {
      _log.clear();
      _selfie = null;
    });
    try {
      final who = await _confirmIdentity(); // 1. who
      if (who == false) throw Exception('Not recognised');
      _add(who == null ? '1. Identity skipped' : '1. Identity confirmed');

      final spot = await _position(); // 2. where
      _add('2. Location: ${spot.latitude.toStringAsFixed(4)}, '
          '${spot.longitude.toStringAsFixed(4)}');

      final selfie = await _takeSelfie(); // 3. proof
      setState(() => _selfie = selfie);
      _add('3. Selfie taken');
      _add('Checked in!');
    } catch (e) {
      _add('Stopped: ${e.toString().replaceFirst('Exception: ', '')}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Check-in')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(onPressed: _checkIn, child: const Text('Check in')),
            const SizedBox(height: 16),
            for (final line in _log)
              Text(line, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            if (_selfie != null) Image.memory(_selfie!, height: 220),
          ],
        ),
      ),
    );
  }
}
