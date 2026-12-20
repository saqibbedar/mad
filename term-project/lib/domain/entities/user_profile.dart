import 'region.dart';

/// The single farmer using this phone: farm location, account and settings.
class UserProfile {
  const UserProfile({
    this.uid,
    this.lat,
    this.lng,
    this.region,
    this.isAnonymous = true,
    this.notificationsEnabled = true,
    this.darkModeEnabled = false,
  });

  /// Null until Firebase has signed the user in. Local data never needs it.
  final String? uid;
  final double? lat;
  final double? lng;

  /// The place picked from the list, or the one nearest to the GPS position.
  /// Null when no bundled place is near, such as outside Pakistan.
  final Region? region;
  final bool isAnonymous;
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  bool get hasLocation => lat != null && lng != null;
}
