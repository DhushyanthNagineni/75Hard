import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/challenge_provider.dart';
import '../../providers/challenge_state_provider.dart';
import '../../providers/journal_provider.dart';
import '../../providers/photo_provider.dart';
import '../../providers/water_provider.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final tasks =
        ref.watch(challengeProvider);

    final challenge =
        ref.watch(challengeStateProvider);

    final water =
        ref.watch(waterProvider);

    final photos =
        ref.watch(photoProvider);

    final journals =
        ref.watch(journalProvider);

    final completedTasks =
        tasks.where((e) => e.completed).length;

    final completionRate =
        tasks.isEmpty
            ? 0
            : ((completedTasks /
                    tasks.length) *
                100)
                .toInt();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Progress",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Card(
              child: ListTile(
                title:
                    const Text("Current Day"),
                trailing: Text(
                  "${challenge?.currentDay ?? 1}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text(
                  "Completion Rate",
                ),
                trailing: Text(
                  "$completionRate%",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text(
                  "Journal Entries",
                ),
                trailing: Text(
                  "${journals.length}",
                ),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text(
                  "Photos Taken",
                ),
                trailing: Text(
                  "${photos.length}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),

                child: Column(
                  children: [

                    const Text(
                      "Water Progress",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "${water?.currentMl ?? 0} / ${water?.goalMl ?? 4000} ml",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    LinearProgressIndicator(
                      value: water == null
                          ? 0
                          : water.currentMl /
                              water.goalMl,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}