import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';


import '../../providers/challenge_provider.dart';
import '../../providers/challenge_state_provider.dart';
import '../../providers/journal_provider.dart';
import '../../providers/photo_provider.dart';
import '../../providers/water_provider.dart';
import '../../providers/day_record_provider.dart';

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
  final records =
    ref.watch(dayRecordProvider);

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
                    child: Padding(
                      padding: const EdgeInsets.all(12),

                      child: Column(
                        children: [

                          const Text(
                            "Challenge Calendar",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          TableCalendar(
                            firstDay: DateTime(2024),
                            lastDay: DateTime(2030),

                            focusedDay: DateTime.now(),

                            calendarBuilders:
                                CalendarBuilders(

                              defaultBuilder:
                                  (context, day, _) {

                                final record =
                                    records.where(
                                  (record) {

                                    return record.date.year ==
                                                day.year &&
                                            record.date.month ==
                                                day.month &&
                                            record.date.day ==
                                                day.day;
                                  },
                                ).firstOrNull;

                                if (record == null) {
                                  return null;
                                }

                                Color color;

                                if (record.completed) {
                                  color = Colors.green;
                                } else {
                                  color = Colors.red;
                                }

                                return Container(
                                  margin:
                                      const EdgeInsets.all(4),

                                  decoration:
                                      BoxDecoration(
                                    color: color,
                                    shape:
                                        BoxShape.circle,
                                  ),

                                  child: Center(
                                    child: Text(
                                      '${day.day}',
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            const SizedBox(height: 20),
            Row(
              children: [

              Expanded(
                child: Card(
                  child: Padding(
                    padding:
                        const EdgeInsets.all(16),

                    child: Column(
                      children: [

                        const Text(
                          "Completed",
                        ),

                        Text(
                          "${records.where((e) => e.completed).length}",
                          style:
                              const TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

                      Expanded(
                        child: Card(
                          child: Padding(
                            padding:
                                const EdgeInsets.all(16),

                            child: Column(
                              children: [

                                const Text(
                                  "Failed",
                                ),

                                Text(
                                  "${records.where((e) => e.failed).length}",
                                  style:
                                      const TextStyle(
                                    fontSize: 24,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                    ),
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