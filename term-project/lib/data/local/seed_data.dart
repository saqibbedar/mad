import '../../domain/entities/crop_lifecycle.dart';
import '../../domain/entities/region.dart';

const seedRegions = [
  Region(
    id: 'mardan',
    urduName: 'مردان',
    englishName: 'Mardan',
    lat: 34.1986,
    lng: 72.0404,
  ),
  Region(
    id: 'swabi',
    urduName: 'صوابی',
    englishName: 'Swabi',
    lat: 34.1202,
    lng: 72.4698,
  ),
  Region(
    id: 'charsadda',
    urduName: 'چارسدہ',
    englishName: 'Charsadda',
    lat: 34.1494,
    lng: 71.7428,
  ),
  Region(
    id: 'nowshera',
    urduName: 'نوشہرہ',
    englishName: 'Nowshera',
    lat: 34.0153,
    lng: 71.9747,
  ),
  Region(
    id: 'peshawar',
    urduName: 'پشاور',
    englishName: 'Peshawar',
    lat: 34.0151,
    lng: 71.5249,
  ),
];

/// Approximate day counts after sowing. They vary with variety and season and
/// should be checked with a local agriculture officer before release.
final seedLifecycles = [
  _lifecycle('wheat', [0, 20, 90, 120, 150], irrigation: 21, weeding: 28),
  _lifecycle('cotton', [0, 15, 60, 130, 180], irrigation: 30, weeding: 35),
  _lifecycle('rice', [0, 20, 70, 105, 135], irrigation: 7, weeding: 25),
  _lifecycle('maize', [0, 15, 55, 90, 110], irrigation: 15, weeding: 25),
  _lifecycle('sugarcane', [0, 35, 240, 300, 365], irrigation: 30, weeding: 45),
  _lifecycle('other', [0, 15, 60, 100, 130], irrigation: 21, weeding: 28),
];

/// [days] holds the start of each stage, then the end of the last one.
CropLifecycle _lifecycle(
  String cropType,
  List<int> days, {
  required int irrigation,
  required int weeding,
}) {
  return CropLifecycle(
    cropType: cropType,
    stages: [
      for (final (i, stage) in GrowthStage.values.indexed)
        StageWindow(stage: stage, startDay: days[i], endDay: days[i + 1]),
    ],
    milestones: [
      Milestone(kind: MilestoneKind.irrigation, day: irrigation),
      Milestone(kind: MilestoneKind.weeding, day: weeding),
      const Milestone(
        kind: MilestoneKind.inspection,
        day: 7,
        repeatEveryDays: 7,
      ),
      Milestone(kind: MilestoneKind.harvest, day: days[3]),
    ],
  );
}
