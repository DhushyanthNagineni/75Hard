import 'package:hive/hive.dart';

part 'journal_model.g.dart';

@HiveType(typeId: 4)
class JournalModel extends HiveObject {

  @HiveField(0)
  DateTime date;

  @HiveField(1)
  String note;

  JournalModel({
    required this.date,
    required this.note,
  });
}