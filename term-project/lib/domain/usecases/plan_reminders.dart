import '../entities/crop_lifecycle.dart';
import '../entities/crop_progress.dart';

class PlannedReminder {
  const PlannedReminder({
    required this.cropId,
    required this.cropType,
    required this.kind,
    required this.at,
  });

  final String cropId;
  final String cropType;
  final MilestoneKind kind;
  final DateTime at;
}

/// One reminder for every coming task, at 7 in the morning of its day. The
/// weekly inspection has none: with several crops it would be daily noise.
class PlanReminders {
  const PlanReminders();

  static const hour = 7;

  List<PlannedReminder> call(List<CropProgress> crops, DateTime now) => [
    for (final progress in crops)
      for (final task in progress.upcoming)
        if (task.kind != MilestoneKind.inspection)
          if (_dueAt(progress, task) case final at when at.isAfter(now))
            PlannedReminder(
              cropId: progress.crop.id,
              cropType: progress.crop.cropType,
              kind: task.kind,
              at: at,
            ),
  ];

  // Counted from the sowing date, so it stays right if [progress] was
  // calculated yesterday.
  DateTime _dueAt(CropProgress progress, UpcomingMilestone task) {
    final sown = progress.crop.sowingDate;
    final day = sown.day + progress.day + task.daysLeft;
    return DateTime(sown.year, sown.month, day, hour);
  }
}
