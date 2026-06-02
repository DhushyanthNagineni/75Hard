
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final settings =
        ref.watch(settingsProvider);
   print(
  "WORKOUT2 = ${settings?.workout2Reminder}",

);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [

          // Workout 1

          Card(
            child: ListTile(
              title: const Text(
                "Workout 1 Reminder",
              ),

              subtitle: Text(
                settings?.workout1Reminder ??
                    "07:00 AM",
              ),

              trailing:
                  const Icon(Icons.edit),

              onTap: () async {

                final picked =
                    await showTimePicker(
                  context: context,
                  initialTime:
                      TimeOfDay.now(),
                );

                if (picked == null) return;

                await ref
                    .read(
                      settingsProvider
                          .notifier,
                    )
                    .updateWorkout1(
                      picked.format(
                        context,
                      ),
                    );
              },
            ),
          ),

          // Workout 2

          Card(
            child: ListTile(
              title: const Text(
                "Workout 2 Reminder",
              ),

              subtitle: Text(
                settings?.workout2Reminder ??
                    "06:00 PM",
              ),

              trailing:
                  const Icon(Icons.edit),

              onTap: () async {

                final picked =
                    await showTimePicker(
                  context: context,
                  initialTime:
                      TimeOfDay.now(),
                );

                if (picked == null) return;

                await ref
                    .read(
                      settingsProvider
                          .notifier,
                    )
                    .updateWorkout2(
                      picked.format(
                        context,
                      ),
                    );
              },
            ),
          ),

          // Water Start

          Card(
            child: ListTile(
              title: const Text(
                "Water Reminder Start",
              ),

              subtitle: Text(
                settings?.waterReminderStart ??
                    "09:00 AM",
              ),

              trailing:
                  const Icon(Icons.edit),

              onTap: () async {

                final picked =
                    await showTimePicker(
                  context: context,
                  initialTime:
                      TimeOfDay.now(),
                );

                if (picked == null) return;

                await ref
                    .read(
                      settingsProvider
                          .notifier,
                    )
                    .updateWaterStart(
                      picked.format(
                        context,
                      ),
                    );
              },
            ),
          ),

          // Water Interval

          Card(
            child: ListTile(
              title: const Text(
                "Water Reminder Interval",
              ),

              subtitle: Text(
                "${settings?.waterReminderInterval ?? 60} minutes",
              ),

              trailing:
                  const Icon(Icons.edit),

              onTap: () async {

                final result =
                    await showDialog<int>(
                  context: context,
                  builder: (_) {

                    return SimpleDialog(
                      title: const Text(
                        "Choose Interval",
                      ),

                      children: [

                        SimpleDialogOption(
                          onPressed: () =>
                              Navigator.pop(
                                  context,
                                  30),
                          child:
                              const Text(
                                  "30 Minutes"),
                        ),

                        SimpleDialogOption(
                          onPressed: () =>
                              Navigator.pop(
                                  context,
                                  60),
                          child:
                              const Text(
                                  "60 Minutes"),
                        ),

                        SimpleDialogOption(
                          onPressed: () =>
                              Navigator.pop(
                                  context,
                                  90),
                          child:
                              const Text(
                                  "90 Minutes"),
                        ),

                        SimpleDialogOption(
                          onPressed: () =>
                              Navigator.pop(
                                  context,
                                  120),
                          child:
                              const Text(
                                  "120 Minutes"),
                        ),
                      ],
                    );
                  },
                );

                if (result == null) return;

                await ref
                    .read(
                      settingsProvider
                          .notifier,
                    )
                    .updateWaterInterval(
                      result,
                    );
              },
            ),
          ),

          // Water Goal

          Card(
            child: ListTile(
              title: const Text(
                "Water Goal",
              ),

              subtitle: Text(
                "${settings?.waterGoal ?? 4000} ml",
              ),

              trailing:
                  const Icon(Icons.edit),

              onTap: () async {

                final controller =
                    TextEditingController(
                  text:
                      "${settings?.waterGoal ?? 4000}",
                );

                final result =
                    await showDialog<int>(
                  context: context,
                  builder: (_) {

                    return AlertDialog(
                      title: const Text(
                        "Water Goal (ml)",
                      ),

                      content: TextField(
                        controller:
                            controller,
                        keyboardType:
                            TextInputType
                                .number,
                      ),

                      actions: [

                        TextButton(
                          onPressed: () {

                            Navigator.pop(
                              context,
                              int.tryParse(
                                controller
                                    .text,
                              ),
                            );
                          },

                          child:
                              const Text(
                            "Save",
                          ),
                        ),
                      ],
                    );
                  },
                );

                if (result == null) return;

                await ref
                    .read(
                      settingsProvider
                          .notifier,
                    )
                    .updateWaterGoal(
                      result,
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}
