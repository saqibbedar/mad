import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/services/reminder_service.dart';
import '../domain/usecases/plan_reminders.dart';
import 'catalog.dart';
import 'providers.dart';

/// Keeps the phone's scheduled reminders equal to the crops and the reminder
/// switch. The app watches it for as long as it runs.
final reminderSyncProvider = Provider<void>((ref) {
  final crops = ref.watch(cropsProvider).value;
  final enabled = ref.watch(
    profileProvider.select((p) => p.value?.notificationsEnabled),
  );
  if (crops == null || enabled == null) return;

  final planned = enabled
      ? const PlanReminders()(crops, DateTime.now())
      : const <PlannedReminder>[];
  final reminders = [
    for (final p in planned)
      Reminder(
        id: Object.hash(p.cropId, p.kind) & 0x7fffffff,
        title: p.kind.urdu,
        body: 'آج ${cropOption(p.cropType).urduName} کا کام ہے',
        at: p.at,
      ),
  ];
  unawaited(_replace(ref.read(reminderServiceProvider), reminders));
});

Future<void> _replace(ReminderService service, List<Reminder> reminders) async {
  try {
    await service.replaceAll(reminders);
  } on Exception catch (e) {
    debugPrint('Could not schedule reminders: $e');
  }
}

/// Asks the user if needed. False when notifications are not allowed.
Future<bool> allowReminders(ReminderService service) async {
  try {
    return await service.requestPermission();
  } on Exception catch (e) {
    debugPrint('Could not ask for notifications: $e');
    return false;
  }
}
