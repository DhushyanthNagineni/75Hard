import 'package:hive/hive.dart';

part 'water_model.g.dart';

@HiveType(typeId: 2)
class WaterModel extends HiveObject {

  @HiveField(0)
  int currentMl;

  @HiveField(1)
  int goalMl;

  WaterModel({
    required this.currentMl,
    required this.goalMl,
  });
}