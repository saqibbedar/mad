abstract class PhoneDialler {
  /// Opens the dialler with [number] filled in. The user decides to call.
  /// Returns false when the phone has no dialler.
  Future<bool> open(String number);
}
