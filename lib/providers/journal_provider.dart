import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/journal_model.dart';

class JournalNotifier
    extends StateNotifier<List<JournalModel>> {

  final Box<JournalModel> box;

  JournalNotifier(this.box)
      : super([]) {
    loadEntries();
  }

  void loadEntries() {
    state = box.values.toList().reversed.toList();
  }

  Future<void> addEntry(String note) async {

    if (note.trim().isEmpty) return;

    final entry = JournalModel(
      date: DateTime.now(),
      note: note,
    );

    await box.add(entry);

    loadEntries();
  }
}

final journalProvider =
    StateNotifierProvider<
        JournalNotifier,
        List<JournalModel>>((ref) {

  final box =
      Hive.box<JournalModel>('journalBox');

  return JournalNotifier(box);
});