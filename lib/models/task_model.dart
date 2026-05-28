import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {

  @HiveField(0)
  final String title;

  @HiveField(1)
  bool completed;

  TaskModel({
    required this.title,
    this.completed = false,
  });
}