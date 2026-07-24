
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hard75/providers/day_record_provider.dart';
import 'package:hard75/services/notification_service.dart';
import '../../providers/challenge_provider.dart';
import '../../providers/challenge_state_provider.dart';
import '../../providers/photo_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/water_provider.dart';

import '../../widgets/photo_card.dart';
import '../../widgets/progress_header.dart';
import '../../widgets/task_card.dart';

import '../../widgets/water_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends ConsumerState<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      checkDailyReset();
    });
  }

  Future<void> checkDailyReset() async {

    final tasks =
        ref.read(challengeProvider);

    final allTasksCompleted =
        tasks.every(
      (task) => task.completed,
    );
    final yesterday =
    DateTime.now().subtract(
      const Duration(days: 1),
    );

final recordNotifier =
    ref.read(
      dayRecordProvider.notifier,
    );

final records =
    ref.read(dayRecordProvider);

final alreadyExists =
    records.any((record) {

  return record.date.year ==
          yesterday.year &&
      record.date.month ==
          yesterday.month &&
      record.date.day ==
          yesterday.day;
});

if (!alreadyExists) {

  await recordNotifier.addRecord(
    date: yesterday,

    completed:
        allTasksCompleted,

    failed:
        !allTasksCompleted,
  );
}
    final resetNeeded =
        await ref
            .read(
              challengeStateProvider.notifier,
            )
            .validateDay(
              allTasksCompleted,
            );

    if (!resetNeeded) return;

    ref
        .read(
          challengeProvider.notifier,
        )
        .resetTasks();

    ref
        .read(
          waterProvider.notifier,
        )
        .reset();

    ref
        .read(
          photoProvider.notifier,
        )
        .resetPhotos();
  }

  @override
  Widget build(BuildContext context) {

    final tasks =
        ref.watch(challengeProvider);

    final challengeState =
        ref.watch(
          challengeStateProvider,
        );

    final water =
        ref.watch(waterProvider);

    final photos =
        ref.watch(photoProvider);

    final settings =
        ref.watch(settingsProvider);

    if (challengeState?.failed ==
        true) {

      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.close,
                size: 100,
                color: Colors.red,
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                "Challenge Failed",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 15,
              ),
              

              ElevatedButton(
                onPressed: () {

                  ref
                      .read(
                        challengeStateProvider
                            .notifier,
                      )
                      .resetChallenge();
                },

                child: const Text(
                  "Restart Challenge",
                ),
              ),
            ],
          ),
        ),
      );
    }

    final completedCount =
        tasks
            .where(
              (task) =>
                  task.completed,
            )
            .length;

    final progress =
        tasks.isEmpty
            ? 0.0
            : completedCount /
                tasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "75 HARD",
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ProgressHeader(
              currentDay:
                  challengeState
                          ?.currentDay ??
                      1,

              completedTasks:
                  completedCount,

              totalTasks:
                  tasks.length,

              progress:
                  progress,
            ),

            const SizedBox(
              height: 20,
            ),

            WaterCard(
              currentMl:
                  water?.currentMl ??
                      0,

              goalMl:
                  settings
                          ?.waterGoal ??
                      4000,

              add250: () {

                ref
                    .read(
                      waterProvider
                          .notifier,
                    )
                    .addWater(
                      250,
                    );
              },

              add500: () {

                ref
                    .read(
                      waterProvider
                          .notifier,
                    )
                    .addWater(
                      500,
                    );
              },
            ),

            const SizedBox(
              height: 20,
            ),

            PhotoCard(
              imagePath:
                  photos.isEmpty
                      ? null
                      : photos
                          .last
                          .imagePath,

              onTap: () {

                ref
                    .read(
                      photoProvider
                          .notifier,
                    )
                    .capturePhoto();
              },
            ),

            const SizedBox(
              height: 25,
            ),

            const Text(
              "Today's Tasks",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            ListView.builder(
              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount:
                  tasks.length,

              itemBuilder:
                  (context, index) {

                final task =
                    tasks[index];

                return TaskCard(
                  title:
                      task.title,

                  completed:
                      task.completed,

                  onTap: () {

                    ref
                        .read(
                          challengeProvider
                              .notifier,
                        )
                        .toggleTask(
                          index,
                        );
                  },
                );
              },
            ),
ElevatedButton(
  onPressed: () async {
    await NotificationService.showNotification(
      title: "Test Notification",
      body: "Notifications are working!",
    );
  },
  child: const Text("Test Notification"),
),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
