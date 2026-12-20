enum Province {
  punjab,
  sindh,
  khyberPakhtunkhwa,
  balochistan,
  islamabad,
  azadKashmir,
  gilgitBaltistan,
}

/// A place bundled with the app, so a farm can be placed and named offline.
class Region {
  const Region({
    required this.id,
    required this.province,
    required this.urduName,
    required this.englishName,
    required this.lat,
    required this.lng,
  });

  final String id;
  final Province province;
  final String urduName;
  final String englishName;
  final double lat;
  final double lng;
}
