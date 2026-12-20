import 'package:flutter/material.dart';

import '../domain/entities/crop_lifecycle.dart';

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
