import 'crop.dart';
import 'crop_lifecycle.dart';

class UpcomingMilestone {
  const UpcomingMilestone({required this.kind, required this.daysLeft});

  final MilestoneKind kind;
  final int daysLeft;
}

/// A crop plus everything derived from its sowing date.
class CropProgress {
  const CropProgress({
    required this.crop,
    required this.day,
    required this.stage,
    required this.fraction,
    required this.upcoming,
  });

  final Crop crop;

  /// Whole days since sowing.
  final int day;
  final GrowthStage stage;

  /// 0 at sowing, 1 at the end of harvest.
  final double fraction;

  /// Tasks still to come, soonest first.
  final List<UpcomingMilestone> upcoming;
}
