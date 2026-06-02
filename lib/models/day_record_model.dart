import 'package:hive/hive.dart';

part 'day_record_model.g.dart';

@HiveType(typeId: 6)
class DayRecordModel extends HiveObject {

  @HiveField(0)
  DateTime date;

  @HiveField(1)
  bool completed;

  @HiveField(2)
  bool failed;

  DayRecordModel({
    required this.date,
    required this.completed,
    required this.failed,
  });
}