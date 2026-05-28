import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/task_model.dart';

class ChallengeNotifier extends StateNotifier<List<TaskModel>> {

  final Box<TaskModel> taskBox;

  ChallengeNotifier(this.taskBox) : super([]) {
    loadTasks();
  }

  void loadTasks() {

    if (taskBox.isEmpty) {

      final defaultTasks = [

        TaskModel(title: "Workout 1"),
        TaskModel(title: "Workout 2"),
        TaskModel(title: "Read 10 Pages"),
        TaskModel(title: "Drink Water"),
        TaskModel(title: "Progress Photo"),

      ];

      taskBox.addAll(defaultTasks);
    }

    state = taskBox.values.toList();
  }

  void toggleTask(int index) {

    final task = state[index];

    task.completed = !task.completed;

    task.save();

    state = [...state];
  }
}

final challengeProvider =
    StateNotifierProvider<ChallengeNotifier, List<TaskModel>>((ref) {

  final taskBox = Hive.box<TaskModel>('tasksBox');

  return ChallengeNotifier(taskBox);
});