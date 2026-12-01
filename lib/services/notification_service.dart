
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();

  static final NotificationService instance =
  NotificationService._();

  final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  bool get isSupported =>
      !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.android;

  Future<void> initialize() async {
    if (!isSupported || _initialized) return;

    tz.initializeTimeZones();

    final String timeZone =
    await FlutterTimezone.getLocalTimezone();

    tz.setLocalLocation(tz.getLocation(timeZone));

    const androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(settings);

    _initialized = true;
  }

  Future<bool> requestPermission() async {
    if (!isSupported) return false;

    await initialize();

    final android = _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    return await android?.requestNotificationsPermission()
        ?? false;
  }

  static const NotificationDetails _details =
  NotificationDetails(
    android: AndroidNotificationDetails(
      'wellness_reminders',
      'Wellness Reminders',
      channelDescription: 'Daily healthy habit reminders',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    ),
  );

  Future<void> showTestNotification() async {
    if (!await requestPermission()) {
      throw Exception('Notification permission is required.');
    }

    await _notifications.show(
      1,
      'Daily Wellness Reminder',
      'Time to drink water and complete your healthy habits!',
      _details,
    );
  }

  Future<void> scheduleDailyReminder(TimeOfDay time) async {
    if (!await requestPermission()) {
      throw Exception('Notification permission is required.');
    }

    final now = tz.TZDateTime.now(tz.local);

    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (!scheduled.isAfter(now)) {
      scheduled = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day + 1,
        time.hour,
        time.minute,
      );
    }

    await _notifications.zonedSchedule(
      2,
      'Daily Wellness Reminder',
      'Remember to complete your daily wellness habits.',
      scheduled,
      _details,
      androidScheduleMode:
      AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents:
      DateTimeComponents.time,
    );
  }

  Future<void> cancelDailyReminder() async {
    if (!isSupported) return;

    await initialize();
    await _notifications.cancel(2);
  }

  Future<bool> isDailyReminderScheduled() async {
    if (!isSupported) return false;

    await initialize();

    final pending =
    await _notifications.pendingNotificationRequests();

    return pending.any((item) => item.id == 2);
  }
}
