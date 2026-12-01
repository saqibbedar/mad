// Week 14, demo 3: fingerprint / face / screen lock with local_auth.
// Works on Android and iOS, and on Windows (Windows Hello). Not in Edge.
import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

void main() => runApp(const MaterialApp(home: LockScreen()));

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _auth = LocalAuthentication();
  bool _unlocked = false;
  String _message = 'Locked';

  Future<void> _whatCanItDo() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final kinds = await _auth.getAvailableBiometrics();
      setState(() => _message =
          'Supported: $supported, kinds: ${kinds.map((k) => k.name).toList()}');
    } catch (e) {
      setState(() => _message = 'Not available here: $e');
    }
  }

  Future<void> _unlock() async {
    try {
      if (!await _auth.isDeviceSupported()) {
        setState(() => _message = 'No screen lock or biometrics on this device');
        return;
      }
      final ok = await _auth.authenticate(
        localizedReason: 'Unlock your notes',
      );
      setState(() {
        _unlocked = ok;
        _message = ok ? 'Unlocked' : 'Not recognised';
      });
    } on LocalAuthException catch (e) {
      setState(() => _message = 'Stopped: ${e.code.name}');
    } catch (e) {
      setState(() => _message = 'Not available here: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biometric Lock')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_unlocked ? Icons.lock_open : Icons.lock,
                size: 150, color: _unlocked ? Colors.green : Colors.grey),
            const SizedBox(height: 16),
            Text(_message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            if (_unlocked)
              const Text('Secret notes: buy chai', style: TextStyle(fontSize: 22))
            else
              const SizedBox(height: 28),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton(
                  onPressed: _whatCanItDo,
                  child: const Text('What can it do?'),
                ),
                ElevatedButton(
                  onPressed: _unlocked
                      ? () => setState(() {
                            _unlocked = false;
                            _message = 'Locked';
                          })
                      : _unlock,
                  child: Text(_unlocked ? 'Lock again' : 'Unlock'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
