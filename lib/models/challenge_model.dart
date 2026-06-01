import 'package:hive/hive.dart';

part 'challenge_model.g.dart';

@HiveType(typeId: 1)
class ChallengeModel extends HiveObject {

  @HiveField(0)
  int currentDay;

  @HiveField(1)
  DateTime startDate;

  @HiveField(2)
  bool challengeCompleted;

    @HiveField(4)
    bool failed;
  @HiveField(3)
   DateTime lastUpdated;

    ChallengeModel({
      required this.currentDay,
      required this.startDate,
      this.challengeCompleted = false,
      this.failed = false,
      DateTime? lastUpdated,
    }) : lastUpdated = lastUpdated ?? DateTime.now() {
  }
}