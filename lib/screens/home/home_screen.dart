import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/challenge_provider.dart';
import '../../providers/challenge_state_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final tasks = ref.watch(challengeProvider);
    final challengeState =
        ref.watch(challengeStateProvider);

    final completedCount = tasks
        .where((task) => task.completed)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("75 HARD"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            Text(
              "DAY ${challengeState?.currentDay ?? 1} / 75",
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(
              value: completedCount / tasks.length,
              minHeight: 12,
              borderRadius: BorderRadius.circular(12),
            ),

            const SizedBox(height: 40),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  final task = tasks[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),

                    child: ListTile(

                      onTap: () {
                        ref
                            .read(challengeProvider.notifier)
                            .toggleTask(index);
                      },

                      leading: Icon(
                        task.completed
                            ? Icons.check_circle
                            : Icons.circle_outlined,

                        color: task.completed
                            ? Colors.green
                            : Colors.grey,
                      ),

                      title: Text(task.title),

                      trailing: const Icon(
                        Icons.arrow_forward_ios_rounded,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}