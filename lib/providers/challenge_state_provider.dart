import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/challenge_model.dart';

class ChallengeStateNotifier
    extends StateNotifier<ChallengeModel?> {

  final Box<ChallengeModel> challengeBox;

  ChallengeStateNotifier(this.challengeBox)
      : super(null) {

    loadChallenge();
  }
  
  void loadChallenge() {

    if (challengeBox.isEmpty) {

      final challenge = ChallengeModel(
        currentDay: 1,
        startDate: DateTime.now(),
        failed: false,
      );

      challengeBox.add(challenge);

      state = challenge;

    } else {

      state = challengeBox.getAt(0);
    }
  }

  void nextDay() {

    if (state == null) return;

    state!.currentDay++;

    if (state!.currentDay >= 75) {
      state!.challengeCompleted = true;
    }

    state!.save();

    state = null;
    state = challengeBox.getAt(0);
  }

  void resetChallenge() {

    if (state == null) return;

    state!.currentDay = 1;
    state!.startDate = DateTime.now();
    state!.challengeCompleted = false;

    state!.save();

    state = null;
    state = challengeBox.getAt(0);
  }
  void failChallenge() {

  if (state == null) return;

  state!.failed = true;

  state!.currentDay = 1;

  state!.startDate =
      DateTime.now();

  state!.save();

  state = null;
  state = challengeBox.getAt(0);
}


Future<bool> validateDay(
    bool allTasksCompleted) async {

  if (state == null) return false;

  final now = DateTime.now();

  final last = state!.lastUpdated;

  final isNewDay =
      now.day != last.day ||
      now.month != last.month ||
      now.year != last.year;

  if (!isNewDay) {
    return false;
  }

  if (allTasksCompleted) {

    state!.currentDay++;

    state!.failed = false;

    if (state!.currentDay >= 75) {
      state!.challengeCompleted = true;
    }

  } else {

    state!.failed = true;

    state!.currentDay = 1;

    state!.startDate =
        DateTime.now();

    state!.challengeCompleted = false;
  }

  state!.lastUpdated = now;

  await state!.save();

  state = null;
  state = challengeBox.getAt(0);

  return true;
}

Future<bool> isNewDay() async {

  if (state == null) return false;

  final now = DateTime.now();

  final last = state!.lastUpdated;

  return now.day != last.day ||
      now.month != last.month ||
      now.year != last.year;
}
}


final challengeStateProvider =
    StateNotifierProvider<
        ChallengeStateNotifier,
        ChallengeModel?>((ref) {

  final box =
      Hive.box<ChallengeModel>('challengeBox');

  return ChallengeStateNotifier(box);
});