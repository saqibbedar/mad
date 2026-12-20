/// A notification the phone shows by itself at [at], without a network.
class Reminder {
  const Reminder({
    required this.id,
    required this.title,
    required this.body,
    required this.at,
  });

  final int id;
  final String title;
  final String body;
  final DateTime at;
}

abstract class ReminderService {
  /// Returns whether the app may show notifications.
  Future<bool> requestPermission();

  /// Replaces everything scheduled earlier with [reminders].
  Future<void> replaceAll(List<Reminder> reminders);
}
