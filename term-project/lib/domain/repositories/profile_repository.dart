import '../entities/region.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  /// Emits a default profile until something has been saved.
  Stream<UserProfile> watch();
  Future<UserProfile> get();

  /// Bundled places in all of Pakistan, available without a network.
  Future<List<Region>> regions();

  /// Keeps the exact position and names it after the nearest place.
  Future<void> saveGpsLocation({required double lat, required double lng});
  Future<void> saveRegion(Region region);
  Future<void> setNotificationsEnabled(bool value);
  Future<void> setDarkModeEnabled(bool value);
}
