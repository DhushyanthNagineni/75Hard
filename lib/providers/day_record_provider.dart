import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/day_record_model.dart';

class DayRecordNotifier
    extends StateNotifier<List<DayRecordModel>> {

  final Box<DayRecordModel> box;

  DayRecordNotifier(this.box)
      : super([]) {

    loadRecords();
  }

  void loadRecords() {

    state = box.values.toList();
  }

  Future<void> addRecord({
    required DateTime date,
    required bool completed,
    required bool failed,
  }) async {

    final record = DayRecordModel(
      date: date,
      completed: completed,
      failed: failed,
    );

    await box.add(record);

    loadRecords();
  }

  bool hasRecordForDate(DateTime date) {

  return state.any((record) {

    return record.date.year == date.year &&
        record.date.month == date.month &&
        record.date.day == date.day;
  });
}
}

final dayRecordProvider =
    StateNotifierProvider<
        DayRecordNotifier,
        List<DayRecordModel>>((ref) {

  final box =
      Hive.box<DayRecordModel>(
    'dayRecordBox',
  );

  return DayRecordNotifier(box);
});