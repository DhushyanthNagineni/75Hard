import 'package:hive_flutter/hive_flutter.dart';

import '../models/task_model.dart';
import '../models/challenge_model.dart';
import '../models/water_model.dart';
import '../models/photo_model.dart';
import '../models/journal_model.dart';
import '../models/settings_model.dart';
import '../models/day_record_model.dart';

class HiveService {

  static Future<void> init() async {

    await Hive.initFlutter();

    Hive.registerAdapter(TaskModelAdapter());
    Hive.registerAdapter(ChallengeModelAdapter());
    Hive.registerAdapter(WaterModelAdapter());
    Hive.registerAdapter(PhotoModelAdapter());
    Hive.registerAdapter(JournalModelAdapter());
    Hive.registerAdapter(SettingsModelAdapter());
    Hive.registerAdapter(DayRecordModelAdapter());

    await Hive.openBox<TaskModel>('tasksBox');
    await Hive.openBox<ChallengeModel>('challengeBox');
    await Hive.openBox<WaterModel>('waterBox');
    await Hive.openBox<PhotoModel>('photoBox');
    await Hive.openBox<JournalModel>('journalBox');
    await Hive.openBox<SettingsModel>('settingsBox');
    await Hive.openBox<DayRecordModel>('dayRecordBox');
  }
} 