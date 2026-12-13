import 'package:flutter/material.dart';

enum HomeViewMode { data, loading, empty, error }

class DistrictOption {
  const DistrictOption({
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

class WeatherAdvice {
  const WeatherAdvice({
    required this.urduText,
    required this.englishRule,
    required this.icon,
    required this.severityColor,
  });

  final String urduText;
  final String englishRule;
  final IconData icon;
  final Color severityColor;
}

class DailyForecastItem {
  const DailyForecastItem({
    required this.urduDay,
    required this.englishDay,
    required this.icon,
    required this.rainDrops,
    required this.highC,
    required this.lowC,
  });

  final String urduDay;
  final String englishDay;
  final IconData icon;
  final int rainDrops; // 0..3
  final int highC;
  final int lowC;
}

class CropCatalogOption {
  const CropCatalogOption({
    required this.id,
    required this.urduName,
    required this.englishName,
    required this.icon,
  });

  final String id;
  final String urduName;
  final String englishName;
  final IconData icon;
}

class CropMilestone {
  const CropMilestone({
    required this.urduTitle,
    required this.englishSubtitle,
    required this.icon,
    this.hasReminder = true,
  });

  final String urduTitle;
  final String englishSubtitle;
  final IconData icon;
  final bool hasReminder;
}

class CropItem {
  const CropItem({
    required this.id,
    required this.urduName,
    required this.englishName,
    required this.sownDateLabel,
    required this.daysSinceSowing,
    required this.stageIndex, // 0=Sowing, 1=Growth, 2=Flowering, 3=Harvest
    required this.progress,
    required this.icon,
    required this.milestones,
  });

  final int id;
  final String urduName;
  final String englishName;
  final String sownDateLabel;
  final int daysSinceSowing;
  final int stageIndex;
  final double progress;
  final IconData icon;
  final List<CropMilestone> milestones;

  String get stageUrdu {
    const stages = ['بوائی', 'بڑھوتری', 'پھول آنا', 'کٹائی'];
    return stages[stageIndex.clamp(0, stages.length - 1)];
  }

  CropItem copyWith({
    int? id,
    String? urduName,
    String? englishName,
    String? sownDateLabel,
    int? daysSinceSowing,
    int? stageIndex,
    double? progress,
    IconData? icon,
    List<CropMilestone>? milestones,
  }) {
    return CropItem(
      id: id ?? this.id,
      urduName: urduName ?? this.urduName,
      englishName: englishName ?? this.englishName,
      sownDateLabel: sownDateLabel ?? this.sownDateLabel,
      daysSinceSowing: daysSinceSowing ?? this.daysSinceSowing,
      stageIndex: stageIndex ?? this.stageIndex,
      progress: progress ?? this.progress,
      icon: icon ?? this.icon,
      milestones: milestones ?? this.milestones,
    );
  }
}

class ProblemCategoryOption {
  const ProblemCategoryOption({
    required this.id,
    required this.urduTitle,
    required this.englishTitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String urduTitle;
  final String englishTitle;
  final IconData icon;
  final Color color;
}

class ProblemLogItem {
  const ProblemLogItem({
    required this.id,
    required this.urduTitle,
    required this.cropUrdu,
    required this.dateLabel,
    required this.isSynced,
    required this.icon,
    required this.accentColor,
    required this.tempC,
    required this.humidityPct,
    required this.rainMm,
    required this.windKmh,
    this.note,
  });

  final int id;
  final String urduTitle;
  final String cropUrdu;
  final String dateLabel;
  final bool isSynced;
  final IconData icon;
  final Color accentColor;
  final int tempC;
  final int humidityPct;
  final int rainMm;
  final int windKmh;
  final String? note;

  ProblemLogItem copyWith({
    int? id,
    String? urduTitle,
    String? cropUrdu,
    String? dateLabel,
    bool? isSynced,
    IconData? icon,
    Color? accentColor,
    int? tempC,
    int? humidityPct,
    int? rainMm,
    int? windKmh,
    String? note,
  }) {
    return ProblemLogItem(
      id: id ?? this.id,
      urduTitle: urduTitle ?? this.urduTitle,
      cropUrdu: cropUrdu ?? this.cropUrdu,
      dateLabel: dateLabel ?? this.dateLabel,
      isSynced: isSynced ?? this.isSynced,
      icon: icon ?? this.icon,
      accentColor: accentColor ?? this.accentColor,
      tempC: tempC ?? this.tempC,
      humidityPct: humidityPct ?? this.humidityPct,
      rainMm: rainMm ?? this.rainMm,
      windKmh: windKmh ?? this.windKmh,
      note: note ?? this.note,
    );
  }
}

const sampleDistricts = [
  DistrictOption(
    id: 'mardan',
    urduName: 'مردان',
    englishName: 'Mardan',
    lat: 34.1986,
    lng: 72.0404,
  ),
  DistrictOption(
    id: 'swabi',
    urduName: 'صوابی',
    englishName: 'Swabi',
    lat: 34.1202,
    lng: 72.4698,
  ),
  DistrictOption(
    id: 'charsadda',
    urduName: 'چارسدہ',
    englishName: 'Charsadda',
    lat: 34.1494,
    lng: 71.7428,
  ),
  DistrictOption(
    id: 'nowshera',
    urduName: 'نوشہرہ',
    englishName: 'Nowshera',
    lat: 34.0153,
    lng: 71.9747,
  ),
  DistrictOption(
    id: 'peshawar',
    urduName: 'پشاور',
    englishName: 'Peshawar',
    lat: 34.0151,
    lng: 71.5249,
  ),
];

const sampleTodayAdvices = [
  WeatherAdvice(
    urduText: 'آج بارش کا امکان ہے، آبپاشی روک دیں',
    englishRule: 'rain >= 60% -> delay irrigation',
    icon: Icons.water_drop_outlined,
    severityColor: Color(0xFF1565C0),
  ),
  WeatherAdvice(
    urduText: 'تیز ہوا چلے گی، سپرے نہ کریں',
    englishRule: 'wind >= 20 km/h -> avoid spraying',
    icon: Icons.air,
    severityColor: Color(0xFFEF6C00),
  ),
];

const sampleWeeklyForecast = [
  DailyForecastItem(
    urduDay: 'آج',
    englishDay: 'Today',
    icon: Icons.thunderstorm_outlined,
    rainDrops: 3,
    highC: 38,
    lowC: 24,
  ),
  DailyForecastItem(
    urduDay: 'پیر',
    englishDay: 'Mon',
    icon: Icons.wb_cloudy_outlined,
    rainDrops: 1,
    highC: 36,
    lowC: 23,
  ),
  DailyForecastItem(
    urduDay: 'منگل',
    englishDay: 'Tue',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 37,
    lowC: 22,
  ),
  DailyForecastItem(
    urduDay: 'بدھ',
    englishDay: 'Wed',
    icon: Icons.grain,
    rainDrops: 2,
    highC: 33,
    lowC: 21,
  ),
  DailyForecastItem(
    urduDay: 'جمعرات',
    englishDay: 'Thu',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 35,
    lowC: 22,
  ),
  DailyForecastItem(
    urduDay: 'جمعہ',
    englishDay: 'Fri',
    icon: Icons.wb_sunny_outlined,
    rainDrops: 0,
    highC: 36,
    lowC: 23,
  ),
  DailyForecastItem(
    urduDay: 'ہفتہ',
    englishDay: 'Sat',
    icon: Icons.wb_cloudy_outlined,
    rainDrops: 1,
    highC: 34,
    lowC: 21,
  ),
];

const sampleCropCatalog = [
  CropCatalogOption(
    id: 'wheat',
    urduName: 'گندم',
    englishName: 'Wheat',
    icon: Icons.grass,
  ),
  CropCatalogOption(
    id: 'cotton',
    urduName: 'کپاس',
    englishName: 'Cotton',
    icon: Icons.eco_outlined,
  ),
  CropCatalogOption(
    id: 'rice',
    urduName: 'چاول',
    englishName: 'Rice',
    icon: Icons.rice_bowl_outlined,
  ),
  CropCatalogOption(
    id: 'maize',
    urduName: 'مکئی',
    englishName: 'Maize',
    icon: Icons.agriculture,
  ),
  CropCatalogOption(
    id: 'sugarcane',
    urduName: 'گنا',
    englishName: 'Sugarcane',
    icon: Icons.forest_outlined,
  ),
  CropCatalogOption(
    id: 'other',
    urduName: 'دیگر',
    englishName: 'Other',
    icon: Icons.spa_outlined,
  ),
];

const defaultMilestones = [
  CropMilestone(
    urduTitle: 'پہلی آبپاشی',
    englishSubtitle: 'first irrigation · in 18 days',
    icon: Icons.water_drop_outlined,
  ),
  CropMilestone(
    urduTitle: 'گوڈی کریں',
    englishSubtitle: 'weeding · in 25 days',
    icon: Icons.yard_outlined,
  ),
  CropMilestone(
    urduTitle: 'کھیت کا معائنہ',
    englishSubtitle: 'field inspection · weekly',
    icon: Icons.search,
    hasReminder: false,
  ),
];

const sampleCrops = [
  CropItem(
    id: 1,
    urduName: 'گندم',
    englishName: 'Wheat',
    sownDateLabel: '12 Nov 2026',
    daysSinceSowing: 18,
    stageIndex: 1,
    progress: 0.42,
    icon: Icons.grass,
    milestones: defaultMilestones,
  ),
  CropItem(
    id: 2,
    urduName: 'کپاس',
    englishName: 'Cotton',
    sownDateLabel: '2 Aug 2026',
    daysSinceSowing: 120,
    stageIndex: 3,
    progress: 0.88,
    icon: Icons.eco_outlined,
    milestones: defaultMilestones,
  ),
];

const sampleProblemCategories = [
  ProblemCategoryOption(
    id: 'yellow_leaves',
    urduTitle: 'پتے پیلے ہونا',
    englishTitle: 'Yellow Leaves',
    icon: Icons.eco,
    color: Color(0xFFF9A825),
  ),
  ProblemCategoryOption(
    id: 'pests',
    urduTitle: 'کیڑے مکوڑے',
    englishTitle: 'Insects / Pests',
    icon: Icons.bug_report_outlined,
    color: Color(0xFFD84315),
  ),
  ProblemCategoryOption(
    id: 'wilting',
    urduTitle: 'مرجھانا',
    englishTitle: 'Wilting / Dryness',
    icon: Icons.wb_twilight,
    color: Color(0xFF6D4C41),
  ),
  ProblemCategoryOption(
    id: 'spots',
    urduTitle: 'دھبے',
    englishTitle: 'Leaf Spots',
    icon: Icons.blur_on,
    color: Color(0xFF5E35B1),
  ),
  ProblemCategoryOption(
    id: 'other',
    urduTitle: 'دیگر',
    englishTitle: 'Other',
    icon: Icons.help_outline,
    color: Color(0xFF546E7A),
  ),
];

const sampleProblems = [
  ProblemLogItem(
    id: 1,
    urduTitle: 'پتے پیلے ہونا',
    cropUrdu: 'گندم',
    dateLabel: '15 Nov 2026',
    isSynced: false,
    icon: Icons.eco,
    accentColor: Color(0xFFF9A825),
    tempC: 36,
    humidityPct: 70,
    rainMm: 2,
    windKmh: 14,
  ),
  ProblemLogItem(
    id: 2,
    urduTitle: 'کیڑے مکوڑے',
    cropUrdu: 'کپاس',
    dateLabel: '9 Nov 2026',
    isSynced: true,
    icon: Icons.bug_report_outlined,
    accentColor: Color(0xFFD84315),
    tempC: 32,
    humidityPct: 58,
    rainMm: 0,
    windKmh: 11,
  ),
  ProblemLogItem(
    id: 3,
    urduTitle: 'دھبے',
    cropUrdu: 'گندم',
    dateLabel: '1 Nov 2026',
    isSynced: true,
    icon: Icons.blur_on,
    accentColor: Color(0xFF5E35B1),
    tempC: 29,
    humidityPct: 64,
    rainMm: 4,
    windKmh: 9,
  ),
];

const sampleHygieneTips = [
  'متاثرہ پتے الگ کریں',
  'اوزار صاف رکھیں',
  'پانی کھڑا نہ ہونے دیں',
];
