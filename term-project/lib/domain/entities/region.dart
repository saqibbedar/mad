/// A district bundled with the app, so a farm can be placed without GPS.
class Region {
  const Region({
    required this.id,
    required this.urduName,
    required this.englishName,
    required this.lat,
    required this.lng,
  });

  final String id;
  final String urduName;
  final String englishName;
  final double lat;
  final double lng;
}
