import 'package:flutter/material.dart';

/// Runs a database write. On failure it tells the user and returns false, so
/// the caller can keep the form open.
Future<bool> tryWrite(
  ScaffoldMessengerState messenger,
  Future<void> Function() write,
) async {
  try {
    await write();
    return true;
  } catch (e, stack) {
    debugPrint('Write failed: $e\n$stack');
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('محفوظ نہیں ہو سکا · Could not save')),
      );
    return false;
  }
}
