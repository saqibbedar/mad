import 'package:flutter/material.dart';

import '../../domain/entities/problem_log.dart';
import '../../domain/entities/sync_status.dart';
import '../catalog.dart';

IconData syncIcon(SyncStatus status) => switch (status) {
  SyncStatus.pending => Icons.schedule,
  SyncStatus.synced => Icons.cloud_done_outlined,
};

String syncLabel(SyncStatus status) => switch (status) {
  SyncStatus.pending => 'باقی ہے',
  SyncStatus.synced => 'محفوظ',
};

/// "Crop · date", or only the date when no crop was chosen.
String problemSubtitle(ProblemLog log) => [
  if (log.cropType != null) cropOption(log.cropType!).urduName,
  formatDate(log.loggedAt),
].join(' · ');
