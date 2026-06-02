
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/settings_model.dart';
import '../services/notification_service.dart';

class SettingsNotifier
    extends StateNotifier<SettingsModel?> {

  final Box<SettingsModel> box;

  SettingsNotifier(this.box)
      : super(null) {
    load();
  }

void refresh() {

  state = null;

  Future.microtask(() {

    state = box.getAt(0);

  });
}
  

Future<void> load() async {



  if (box.isEmpty) {



    final settings = SettingsModel(

      workout1Reminder: "07:00 AM",

      workout2Reminder: "06:00 PM",

      waterReminderStart: "09:00 AM",

      waterReminderInterval: 60,

      waterGoal: 4000,

    );



    await box.add(settings);



    state = settings;



    print("SETTINGS CREATED");



  } else {



    state = box.getAt(0);



    print(

      "SETTINGS LOADED: ${state?.waterGoal}",

    );

  }

}

 
  Future<void> updateWorkout1(
  String time,
) async {

  if (state == null) return;

  state!.workout1Reminder = time;

  await state!.save();

  try {

    await NotificationService
        .cancelNotification(1);

    await NotificationService
        .scheduleDailyNotification(
      id: 1,
      title: "Workout 1 💪",
      body: "Time for your first workout.",
      time: NotificationService
          .parseTime(time),
    );

  } catch (e) {

    print(
      "Workout1 Notification Error: $e",
    );
  }

  refresh();
}
Future<void> updateWorkout2(String time) async {

  print("WORKOUT2 START");

  if (state == null) return;

  state!.workout2Reminder = time;

  await state!.save();

  print("WORKOUT2 SAVED");

  try {

    await NotificationService.cancelNotification(2);

    await NotificationService.scheduleDailyNotification(
      id: 2,
      title: "Workout 2 🔥",
      body: "Don't forget your second workout.",
      time: NotificationService.parseTime(time),
    );

    print("WORKOUT2 SCHEDULED");

  } catch (e) {

    print("WORKOUT2 ERROR: $e");
  }

  refresh();

  print("WORKOUT2 REFRESHED");
}
Future<void> updateWaterStart(
  String time,
) async {

  if (state == null) return;

  state!.waterReminderStart = time;

  await state!.save();

  try {

    await NotificationService
        .scheduleWaterNotifications(
      startTime:
          NotificationService.parseTime(
        state!.waterReminderStart,
      ),

      intervalMinutes:
          state!.waterReminderInterval,
    );

  } catch (e) {

    print(
      "Water Start Notification Error: $e",
    );
  }

  refresh();
}

Future<void> updateWaterInterval(
  int minutes,
) async {

  if (state == null) return;

  state!.waterReminderInterval =
      minutes;

  await state!.save();

  try {

    await NotificationService
        .scheduleWaterNotifications(
      startTime:
          NotificationService.parseTime(
        state!.waterReminderStart,
      ),

      intervalMinutes:
          state!.waterReminderInterval,
    );

  } catch (e) {

    print(
      "Water Interval Notification Error: $e",
    );
  }

  refresh();
}

Future<void> updateWaterGoal(
  int goal,
) async {

  if (state == null) return;

  state!.waterGoal = goal;

  await state!.save();

  refresh();
}
}

final settingsProvider =
    StateNotifierProvider<
        SettingsNotifier,
        SettingsModel?>((ref) {

  final box =
      Hive.box<SettingsModel>('settingsBox');

  return SettingsNotifier(box);
});

