enum GrowthStage { sowing, growth, flowering, harvest }

/// Days after sowing on which one stage starts and ends.
class StageWindow {
  const StageWindow({
    required this.stage,
    required this.startDay,
    required this.endDay,
  });

  final GrowthStage stage;
  final int startDay;
  final int endDay;
}

enum MilestoneKind { irrigation, weeding, inspection, harvest }

/// A care task, due once on [day] or repeating every [repeatEveryDays].
class Milestone {
  const Milestone({
    required this.kind,
    required this.day,
    this.repeatEveryDays,
  });

  final MilestoneKind kind;
  final int day;
  final int? repeatEveryDays;
}

/// Reference data for one crop type.
class CropLifecycle {
  const CropLifecycle({
    required this.cropType,
    required this.stages,
    required this.milestones,
  });

  final String cropType;

  /// Ordered by [StageWindow.startDay]. Never empty.
  final List<StageWindow> stages;
  final List<Milestone> milestones;
}
