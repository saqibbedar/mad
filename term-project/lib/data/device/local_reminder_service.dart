import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../domain/services/reminder_service.dart';

/// Reminders kept by Android itself, so they need neither network nor FCM.
class LocalReminderService implements ReminderService {
  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'crop_tasks',
      'فصل کے کام',
      channelDescription: 'آبپاشی، گوڈی اور کٹائی کی یاد دہانی',
    ),
  );

  final _plugin = FlutterLocalNotificationsPlugin();
  late final Future<void> _ready = _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
  );
  Future<void> _lastReplace = Future.value();

  @override
  Future<bool> requestPermission() async {
    await _ready;
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.requestNotificationsPermission() ?? false;
  }

  // One after the other, so two quick changes cannot mix their reminders.
  @override
  Future<void> replaceAll(List<Reminder> reminders) => _lastReplace =
      _lastReplace.catchError((_) {}).then((_) => _replace(reminders));

  Future<void> _replace(List<Reminder> reminders) async {
    await _ready;
    await _plugin.cancelAllPendingNotifications();
    for (final r in reminders) {
      await _plugin.zonedSchedule(
        id: r.id,
        title: r.title,
        body: r.body,
        // The same moment, written in UTC. No time zone database is needed.
        scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
        notificationDetails: _details,
        // May be some minutes late; exact alarms need an extra permission.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
