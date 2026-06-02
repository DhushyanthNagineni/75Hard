import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hard75/models/settings_model.dart';
import 'package:hard75/services/notification_service.dart';
import 'package:hive/hive.dart';

import '../models/water_model.dart';

import 'challenge_provider.dart';
import 'settings_provider.dart';

class WaterNotifier
    extends StateNotifier<WaterModel?> {

  final Box<WaterModel> box;
  final Ref ref;
  SettingsModel? get settings => ref.read(settingsProvider);

  int get goal => settings?.waterGoal ?? 4000;

  WaterNotifier(
    this.box,
    this.ref,
  ) : super(null) {
    load();
  }


  void load() {
    if (box.isEmpty) {

      final water = WaterModel(
        currentMl: 0,
        goalMl: settings?.waterGoal ?? 4000,
      );

      box.add(water);

      state = water;

    } else {

      state = box.getAt(0);
    }
  }

 Future<void> addWater(int ml) async {

  if (state == null) return;

  final water = state!;

  water.currentMl += ml;
  water.save();

  state = null;
  state = water;

 if (water.currentMl >= goal) {

  await NotificationService
      .cancelWaterNotifications();

  ref
      .read(challengeProvider.notifier)
      .setWaterTask(true);
}

  water.save();

  if (water.currentMl >= goal) {
    await NotificationService
    .cancelWaterNotifications();

  ref
      .read(challengeProvider.notifier)
      .setWaterTask(true);

}

  state = null;
  state = water;
}
  void reset() {

  if (state == null) return;

  final water = state!;

  water.currentMl = 0;

  water.save();

  state = null;
  state = water;
}
}

final waterProvider =
    StateNotifierProvider<WaterNotifier, WaterModel?>(
  (ref) {

    final box =
        Hive.box<WaterModel>('waterBox');

    return WaterNotifier(
      box,
      ref,
    );
  },
);