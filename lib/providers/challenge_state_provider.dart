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

    state = state;
  }

  void resetChallenge() {

    if (state == null) return;

    state!.currentDay = 1;
    state!.startDate = DateTime.now();
    state!.challengeCompleted = false;

    state!.save();

    state = state;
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