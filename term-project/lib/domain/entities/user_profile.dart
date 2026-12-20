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

  /// Null when the farm was pinned by GPS instead of picked from the list.
  final Region? region;
  final bool isAnonymous;
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  bool get hasLocation => lat != null && lng != null;
}
