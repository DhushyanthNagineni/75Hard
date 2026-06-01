
import 'package:hive/hive.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 5)
class SettingsModel extends HiveObject {

  @HiveField(0)
  String workout1Reminder;

  @HiveField(1)
  String workout2Reminder;

  @HiveField(2)
  String waterReminderStart;

  @HiveField(3)
  int waterReminderInterval;

  @HiveField(4)
  int waterGoal;

  SettingsModel({
    required this.workout1Reminder,
    required this.workout2Reminder,
    required this.waterReminderStart,
    required this.waterReminderInterval,
    required this.waterGoal,
  });
}
