abstract class NetworkMonitor {
  /// Whether there is a connection: first the state now, then every change.
  Stream<bool> get online;
}
