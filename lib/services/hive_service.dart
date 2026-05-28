import 'package:hive_flutter/hive_flutter.dart';

import '../models/task_model.dart';
import '../models/challenge_model.dart';

class HiveService {

  static Future<void> init() async {

    await Hive.initFlutter();

    Hive.registerAdapter(TaskModelAdapter());
    Hive.registerAdapter(ChallengeModelAdapter());

    await Hive.openBox<TaskModel>('tasksBox');
    await Hive.openBox<ChallengeModel>('challengeBox');
  }
}