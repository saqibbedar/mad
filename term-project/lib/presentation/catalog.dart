import 'package:flutter/material.dart';

import '../domain/entities/crop.dart';
import '../domain/entities/crop_lifecycle.dart';
import '../domain/entities/problem_log.dart';
import '../domain/entities/region.dart';
import '../domain/entities/user_profile.dart';
import '../domain/entities/weather.dart';
import '../domain/services/auth_service.dart';
import '../domain/usecases/get_farming_advice.dart';

// How the ids stored in the database look on screen.

class CropOption {
  const CropOption(this.id, this.urduName, this.englishName, this.icon);

  final String id;
  final String urduName;
  final String englishName;
  final IconData icon;
}

const cropOptions = [
  CropOption('wheat', 'گندم', 'Wheat', Icons.grass),
  CropOption('cotton', 'کپاس', 'Cotton', Icons.eco_outlined),
  CropOption('rice', 'چاول', 'Rice', Icons.rice_bowl_outlined),
  CropOption('maize', 'مکئی', 'Maize', Icons.agriculture),
  CropOption('sugarcane', 'گنا', 'Sugarcane', Icons.forest_outlined),
  CropOption('other', 'دیگر', 'Other', Icons.spa_outlined),
];

CropOption cropOption(String id) =>
    cropOptions.firstWhere((c) => c.id == id, orElse: () => cropOptions.last);

/// Longest name a farmer can type. Well under what the security rules accept.
const maxCropNameLength = 40;

extension CropDisplayName on Crop {
  String get displayName => cropName ?? cropOption(cropType).urduName;
}

extension ProblemCropName on ProblemLog {
  /// Null when no crop was chosen.
  String? get cropDisplayName =>
      cropName ?? (cropType == null ? null : cropOption(cropType!).urduName);
}

class ProblemCategory {
  const ProblemCategory(
    this.id,
    this.urduTitle,
    this.englishTitle,
    this.icon,
    this.color,
  );

  final String id;
  final String urduTitle;
  final String englishTitle;
  final IconData icon;
  final Color color;
}

const problemCategories = [
  ProblemCategory(
    'yellow_leaves',
    'پتے پیلے ہونا',
    'Yellow Leaves',
    Icons.eco,
    Color(0xFFF9A825),
  ),
  ProblemCategory(
    'pests',
    'کیڑے مکوڑے',
    'Insects / Pests',
    Icons.bug_report_outlined,
    Color(0xFFD84315),
  ),
  ProblemCategory(
    'wilting',
    'مرجھانا',
    'Wilting / Dryness',
    Icons.wb_twilight,
    Color(0xFF6D4C41),
  ),
  ProblemCategory(
    'spots',
    'دھبے',
    'Leaf Spots',
    Icons.blur_on,
    Color(0xFF5E35B1),
  ),
  ProblemCategory(
    'other',
    'دیگر',
    'Other',
    Icons.help_outline,
    Color(0xFF546E7A),
  ),
];

ProblemCategory problemCategory(String id) => problemCategories.firstWhere(
  (c) => c.id == id,
  orElse: () => problemCategories.last,
);

extension ProvinceLabel on Province {
  String get urduLabel => switch (this) {
    Province.punjab => 'پنجاب',
    Province.sindh => 'سندھ',
    Province.khyberPakhtunkhwa => 'خیبر پختونخوا',
    Province.balochistan => 'بلوچستان',
    Province.islamabad => 'اسلام آباد',
    Province.azadKashmir => 'آزاد کشمیر',
    Province.gilgitBaltistan => 'گلگت بلتستان',
  };

  String get englishLabel => switch (this) {
    Province.punjab => 'Punjab',
    Province.sindh => 'Sindh',
    Province.khyberPakhtunkhwa => 'Khyber Pakhtunkhwa',
    Province.balochistan => 'Balochistan',
    Province.islamabad => 'Islamabad Capital Territory',
    Province.azadKashmir => 'Azad Kashmir',
    Province.gilgitBaltistan => 'Gilgit-Baltistan',
  };
}

extension AuthFailureLabel on AuthFailureReason {
  String get urdu => switch (this) {
    AuthFailureReason.cancelled => 'منسوخ کر دیا گیا',
    AuthFailureReason.offline => 'انٹرنیٹ دستیاب نہیں، دوبارہ کوشش کریں',
    AuthFailureReason.tooManyAttempts =>
      'بہت زیادہ کوششیں ہوئیں، کچھ دیر بعد کوشش کریں',
    AuthFailureReason.alreadyUsed => 'یہ اکاؤنٹ پہلے سے موجود ہے',
    AuthFailureReason.wrongAccount =>
      'یہ وہ گوگل اکاؤنٹ نہیں جس سے ریکارڈ محفوظ ہے',
    AuthFailureReason.unavailable => 'یہ سہولت ابھی دستیاب نہیں',
  };
}

extension FarmPlaceName on UserProfile {
  String get placeName => region?.urduName ?? 'میرا کھیت';
}

extension GrowthStageLabel on GrowthStage {
  String get urdu => switch (this) {
    GrowthStage.sowing => 'بوائی',
    GrowthStage.growth => 'بڑھوتری',
    GrowthStage.flowering => 'پھول آنا',
    GrowthStage.harvest => 'کٹائی',
  };
}

extension MilestoneLabel on MilestoneKind {
  String get urdu => switch (this) {
    MilestoneKind.irrigation => 'پہلی آبپاشی',
    MilestoneKind.weeding => 'گوڈی کریں',
    MilestoneKind.inspection => 'کھیت کا معائنہ',
    MilestoneKind.harvest => 'کٹائی کی تیاری',
  };

  IconData get icon => switch (this) {
    MilestoneKind.irrigation => Icons.water_drop_outlined,
    MilestoneKind.weeding => Icons.yard_outlined,
    MilestoneKind.inspection => Icons.search,
    MilestoneKind.harvest => Icons.agriculture,
  };
}

extension WeatherConditionLabel on WeatherCondition {
  String get urdu => switch (this) {
    WeatherCondition.clear => 'صاف موسم',
    WeatherCondition.cloudy => 'بادل',
    WeatherCondition.fog => 'دھند',
    WeatherCondition.rain => 'بارش',
    WeatherCondition.snow => 'برف باری',
    WeatherCondition.thunderstorm => 'گرج چمک',
  };

  IconData get icon => switch (this) {
    WeatherCondition.clear => Icons.wb_sunny_outlined,
    WeatherCondition.cloudy => Icons.cloud_outlined,
    WeatherCondition.fog => Icons.foggy,
    WeatherCondition.rain => Icons.umbrella_outlined,
    WeatherCondition.snow => Icons.ac_unit,
    WeatherCondition.thunderstorm => Icons.thunderstorm_outlined,
  };
}

extension FarmingAdviceLabel on FarmingAdvice {
  String get urdu => switch (this) {
    FarmingAdvice.delayIrrigation => 'آج بارش کا امکان ہے، آبپاشی روک دیں',
    FarmingAdvice.avoidSpraying => 'تیز ہوا چلے گی، سپرے نہ کریں',
    FarmingAdvice.irrigate => 'شدید گرمی ہے، فصل کو پانی دیں',
    FarmingAdvice.noRisk => 'آج موسم کا کوئی خاص خطرہ نہیں',
  };

  IconData get icon => switch (this) {
    FarmingAdvice.delayIrrigation => Icons.water_drop_outlined,
    FarmingAdvice.avoidSpraying => Icons.air,
    FarmingAdvice.irrigate => Icons.local_fire_department_outlined,
    FarmingAdvice.noRisk => Icons.check_circle_outline,
  };

  Color get color => switch (this) {
    FarmingAdvice.delayIrrigation => const Color(0xFF1565C0),
    FarmingAdvice.avoidSpraying => const Color(0xFFEF6C00),
    FarmingAdvice.irrigate => const Color(0xFFC62828),
    FarmingAdvice.noRisk => const Color(0xFF2E7D32),
  };
}

const _urduWeekdays = ['پیر', 'منگل', 'بدھ', 'جمعرات', 'جمعہ', 'ہفتہ', 'اتوار'];

String formatWeekday(DateTime d) => _urduWeekdays[d.weekday - 1];

/// "Last updated" in words, for example "2 hours ago".
String formatAge(DateTime time, DateTime now) {
  final age = now.difference(time);
  if (age.isNegative) return formatDate(time);
  return switch (age) {
    Duration(inMinutes: < 1) => 'ابھی',
    Duration(inHours: < 1) => '${age.inMinutes} منٹ پہلے',
    Duration(inDays: < 1) => '${age.inHours} گھنٹے پہلے',
    _ => '${age.inDays} دن پہلے',
  };
}

const hygieneTips = [
  'متاثرہ پتے الگ کریں',
  'اوزار صاف رکھیں',
  'پانی کھڑا نہ ہونے دیں',
];

const _urduMonths = [
  'جنوری',
  'فروری',
  'مارچ',
  'اپریل',
  'مئی',
  'جون',
  'جولائی',
  'اگست',
  'ستمبر',
  'اکتوبر',
  'نومبر',
  'دسمبر',
];

String formatDate(DateTime d) =>
    '${d.day} ${_urduMonths[d.month - 1]} ${d.year}';
