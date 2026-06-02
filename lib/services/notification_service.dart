
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {

  static final FlutterLocalNotificationsPlugin
      notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {

    tz.initializeTimeZones();

    tz.setLocalLocation(
      tz.getLocation('Asia/Kolkata'),
    );

    const android =
        AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const settings =
        InitializationSettings(
      android: android,
    );

    await notifications.initialize(
      settings,
    );

    await notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> showNotification({
    required String title,
    required String body,
  }) async {

    const details =
        NotificationDetails(
      android: AndroidNotificationDetails(
        'hard75_channel',
        '75 Hard Notifications',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    await notifications.show(
      0,
      title,
      body,
      details,
    );
  }

  static Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
  }) async {

    final now = DateTime.now();

    var scheduledDate = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (scheduledDate.isBefore(now)) {

      scheduledDate =
          scheduledDate.add(
        const Duration(days: 1),
      );
    }

    print(
      "Scheduling $title at $scheduledDate",
    );

    await notifications.zonedSchedule(
      id,

      title,

      body,

      tz.TZDateTime.from(
        scheduledDate,
        tz.local,
      ),

      const NotificationDetails(
        android:
            AndroidNotificationDetails(
          'hard75_channel',
          '75 Hard Notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),

      androidScheduleMode:
          AndroidScheduleMode
              .inexactAllowWhileIdle,

      matchDateTimeComponents:
          DateTimeComponents.time,

      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation
              .absoluteTime,
    );
  }

  static Future<void>
      cancelNotification(
    int id,
  ) async {

    await notifications.cancel(id);
  }

  static Future<void>
      cancelWaterNotifications() async {

    for (int i = 0; i < 24; i++) {

      await notifications.cancel(
        100 + i,
      );
    }
  }

  static TimeOfDay parseTime(
      String value) {

    final parts =
        value.split(' ');

    final time =
        parts[0].split(':');

    int hour =
        int.parse(time[0]);

    final minute =
        int.parse(time[1]);

    final period =
        parts[1];

    if (period == 'PM' &&
        hour != 12) {

      hour += 12;
    }

    if (period == 'AM' &&
        hour == 12) {

      hour = 0;
    }

    return TimeOfDay(
      hour: hour,
      minute: minute,
    );
  }

  static Future<void>
      scheduleWaterNotifications({
    required TimeOfDay startTime,
    required int intervalMinutes,
  }) async {

    await cancelWaterNotifications();

    final now = DateTime.now();

    DateTime reminder = DateTime(
      now.year,
      now.month,
      now.day,
      startTime.hour,
      startTime.minute,
    );

    if (reminder.isBefore(now)) {

      reminder =
          reminder.add(
        const Duration(days: 1),
      );
    }

    for (int i = 0;
        i < 24;
        i++) {

      final scheduled =
          reminder.add(
        Duration(
          minutes:
              intervalMinutes * i,
        ),
      );

      await notifications.zonedSchedule(
        100 + i,

        "💧 Water Reminder",

        "Time to drink water.",

        tz.TZDateTime.from(
          scheduled,
          tz.local,
        ),

        const NotificationDetails(
          android:
              AndroidNotificationDetails(
            'hard75_channel',
            '75 Hard Notifications',
            importance:
                Importance.max,
            priority:
                Priority.high,
          ),
        ),

        androidScheduleMode:
            AndroidScheduleMode
                .inexactAllowWhileIdle,

        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation
                .absoluteTime,
      );
    }
  }

  static Future<void>
      scheduleTestNotification() async {

    final date =
        DateTime.now().add(
      const Duration(minutes: 1),
    );

    print(
      "TEST scheduled for $date",
    );

    await notifications.zonedSchedule(
      999,

      "TEST",

      "Scheduled Notification Works",

      tz.TZDateTime.from(
        date,
        tz.local,
      ),

      const NotificationDetails(
        android:
            AndroidNotificationDetails(
          'hard75_channel',
          '75 Hard Notifications',
          importance:
              Importance.max,
          priority:
              Priority.high,
        ),
      ),

      androidScheduleMode:
          AndroidScheduleMode
              .inexactAllowWhileIdle,

      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation
              .absoluteTime,
    );
  }
}
