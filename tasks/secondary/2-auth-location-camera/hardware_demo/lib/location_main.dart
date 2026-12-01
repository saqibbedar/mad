// Week 14, demo 2: GPS with geolocator.
// Where am I? -> Mark this spot -> move -> see the distance. Live = stream.
// Edge: the browser asks for permission (localhost is allowed).
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const MaterialApp(home: LocationScreen()));

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  Position? _here; // where the phone is now
  Position? _mark; // the spot we marked, for example "the classroom"
  String _message = 'Press "Where am I?"';
  StreamSubscription<Position>? _live;

  // The three checks from the slides: service on? permission? then read.
  Future<Position> _getPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Location is switched off');
    }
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

  Future<void> _whereAmI() async {
    try {
      final p = await _getPosition();
      setState(() {
        _here = p;
        _message = 'Got it';
      });
    } catch (e) {
      setState(() => _message = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _toggleLive() {
    if (_live != null) {
      _live!.cancel();
      setState(() => _live = null);
      return;
    }
    if (_here == null) {
      setState(() => _message = 'Press "Where am I?" first');
      return;
    }
    _live = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).listen(
      (p) => setState(() => _here = p),
      onError: (e) => setState(() => _message = 'Live stopped: $e'),
    );
    setState(() => _message = 'Live updates on');
  }

  @override
  void dispose() {
    _live?.cancel(); // stop listening, like cancelling a Timer
    super.dispose();
  }

  String get _distanceText {
    if (_here == null || _mark == null) return 'Mark a spot, then move';
    final metres = Geolocator.distanceBetween(
      _mark!.latitude,
      _mark!.longitude,
      _here!.latitude,
      _here!.longitude,
    );
    final where = metres <= 50 ? 'INSIDE' : 'OUTSIDE';
    return '${metres.toStringAsFixed(0)} m from the spot: $where';
  }

  @override
  Widget build(BuildContext context) {
    const big = TextStyle(fontSize: 22);
    return Scaffold(
      appBar: AppBar(title: const Text('GPS')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_message, style: big),
            const SizedBox(height: 12),
            Text(
              _here == null
                  ? 'Position: unknown'
                  : 'Lat ${_here!.latitude.toStringAsFixed(5)}\n'
                      'Lng ${_here!.longitude.toStringAsFixed(5)}\n'
                      'Accuracy ${_here!.accuracy.toStringAsFixed(0)} m',
              style: big,
            ),
            const SizedBox(height: 12),
            Text(_distanceText, style: big),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: _whereAmI,
                  child: const Text('Where am I?'),
                ),
                ElevatedButton(
                  onPressed: _here == null
                      ? null
                      : () => setState(() => _mark = _here),
                  child: const Text('Mark this spot'),
                ),
                ElevatedButton(
                  onPressed: _toggleLive,
                  child: Text(_live == null ? 'Live: start' : 'Live: stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
