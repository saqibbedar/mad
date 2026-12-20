import '../entities/crop.dart';
import '../entities/crop_lifecycle.dart';
import '../entities/crop_progress.dart';

/// Turns a sowing date into today's stage, progress and upcoming tasks.
class CalculateCropProgress {
  const CalculateCropProgress();

  CropProgress call(Crop crop, CropLifecycle lifecycle, {DateTime? today}) {
    final day = _daysBetween(crop.sowingDate, today ?? DateTime.now());
    final current = lifecycle.stages.lastWhere(
      (s) => day >= s.startDay,
      orElse: () => lifecycle.stages.first,
    );
    final upcoming = [
      for (final m in lifecycle.milestones) ?_next(m, day, lifecycle),
    ]..sort((a, b) => a.daysLeft.compareTo(b.daysLeft));

    return CropProgress(
      crop: crop,
      day: day,
      stage: current.stage,
      fraction: (day / lifecycle.stages.last.endDay).clamp(0.0, 1.0),
      upcoming: upcoming,
    );
  }

  UpcomingMilestone? _next(Milestone m, int day, CropLifecycle lifecycle) {
    var due = m.day;
    final every = m.repeatEveryDays;
    if (every != null && day > due) {
      due += ((day - due) / every).ceil() * every;
    }
    if (due < day || due > lifecycle.stages.last.endDay) return null;
    return UpcomingMilestone(kind: m.kind, daysLeft: due - day);
  }

  // Calendar days in UTC, so daylight saving and the time of day cannot
  // shift the result by one.
  int _daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    final days = b.difference(a).inDays;
    return days < 0 ? 0 : days;
  }
}
