// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../providers/challenge_provider.dart';
// import '../../providers/challenge_state_provider.dart';
// import '../../providers/water_provider.dart';
// import '../../providers/photo_provider.dart';

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final tasks = ref.watch(challengeProvider);
//     final challengeState = ref.watch(challengeStateProvider);
//     final water = ref.watch(waterProvider);

//     final completedCount =
//         tasks.where((task) => task.completed).length;

//     final progress =
//         tasks.isEmpty ? 0.0 : completedCount / tasks.length;

//     final waterProgress = water == null
//         ? 0.0
//         : water.currentMl / water.goalMl;
      
//     final photos = ref.watch(photoProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("75 HARD"),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             const SizedBox(height: 10),

//             Text(
//               "DAY ${challengeState?.currentDay ?? 1} / 75",
//               style: const TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 8),

//             Text(
//               "${(progress * 100).toInt()}% Complete",
//               style: const TextStyle(
//                 fontSize: 16,
//               ),
//             ),

//             const SizedBox(height: 8),

//             Text(
//               "$completedCount / ${tasks.length} Tasks Completed",
//               style: const TextStyle(
//                 fontSize: 18,
//               ),
//             ),

//             const SizedBox(height: 15),

//             LinearProgressIndicator(
//               value: progress,
//               minHeight: 12,
//               borderRadius: BorderRadius.circular(12),
//             ),

//             const SizedBox(height: 25),

//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [

//                     const Text(
//                       "Water Intake",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 10),

//                     Text(
//                       "${water?.currentMl ?? 0} ml / ${water?.goalMl ?? 4000} ml",
//                     ),

//                     const SizedBox(height: 10),

//                     LinearProgressIndicator(
//                       value: waterProgress,
//                       minHeight: 10,
//                       borderRadius: BorderRadius.circular(10),
//                     ),

//                     const SizedBox(height: 15),

//                     Row(
//                       mainAxisAlignment:
//                           MainAxisAlignment.spaceEvenly,
//                       children: [

//                         ElevatedButton(
//                           onPressed: () {
//                             ref
//                                 .read(waterProvider.notifier)
//                                 .addWater(250);
//                           },
//                           child: const Text("+250ml"),
//                         ),

//                         ElevatedButton(
//                           onPressed: () {
//                             ref
//                                 .read(waterProvider.notifier)
//                                 .addWater(500);
//                           },
//                           child: const Text("+500ml"),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 25),
//             Card(
//   child: Padding(
//     padding: const EdgeInsets.all(16),
//     child: Column(
//       children: [

//         const Text(
//           "Progress Photo",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),

//         const SizedBox(height: 10),

//         if (photos.isNotEmpty)
//           Image.network(
//             photos.last.imagePath,
//             height: 200,
//             fit: BoxFit.cover,
//           ),

//         const SizedBox(height: 10),

//         ElevatedButton.icon(
//           onPressed: () {
//             ref
//                 .read(photoProvider.notifier)
//                 .capturePhoto();
//           },
//           icon: const Icon(Icons.camera_alt),
//           label: const Text("Take Photo"),
//         ),
//       ],
//     ),
//   ),
// ),
//             const SizedBox(height: 25),

//             const Text(
//               "Today's Tasks",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 10),

//             ListView.builder(
//               shrinkWrap: true,
//               physics:
//                   const NeverScrollableScrollPhysics(),
//               itemCount: tasks.length,
//               itemBuilder: (context, index) {

//                 final task = tasks[index];

//                 return Card(
//                   margin: const EdgeInsets.only(
//                     bottom: 15,
//                   ),
//                   child: ListTile(
//                     onTap: () {
//                       ref
//                           .read(
//                               challengeProvider.notifier)
//                           .toggleTask(index);
//                     },

//                     leading: Icon(
//                       task.completed
//                           ? Icons.check_circle
//                           : Icons.circle_outlined,
//                       color: task.completed
//                           ? Colors.green
//                           : Colors.grey,
//                     ),

//                     title: Text(task.title),

//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                     ),
//                   ),
//                 );
              
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/challenge_provider.dart';
import '../../providers/challenge_state_provider.dart';
import '../../providers/water_provider.dart';
import '../../providers/photo_provider.dart';
import '../../providers/settings_provider.dart';

import '../../widgets/progress_header.dart';
import '../../widgets/water_card.dart';
import '../../widgets/photo_card.dart';
import '../../widgets/task_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final tasks = ref.watch(challengeProvider);
    final challengeState =
        ref.watch(challengeStateProvider);

    final water = ref.watch(waterProvider);

    final photos = ref.watch(photoProvider);

    final completedCount =
        tasks.where((task) => task.completed).length;

    final progress =
        tasks.isEmpty ? 0.0 : completedCount / tasks.length;
    final settings =
    ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("75 HARD"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            ProgressHeader(
              currentDay:
                  challengeState?.currentDay ?? 1,

              completedTasks: completedCount,

              totalTasks: tasks.length,

              progress: progress,
            ),

            const SizedBox(height: 20),

            WaterCard(
              currentMl:
                  water?.currentMl ?? 0,

              goalMl:
                  settings?.waterGoal ?? 4000,

              add250: () {
                ref
                    .read(
                      waterProvider.notifier,
                    )
                    .addWater(250);
              },

              add500: () {
                ref
                    .read(
                      waterProvider.notifier,
                    )
                    .addWater(500);
              },
            ),

            const SizedBox(height: 20),

            PhotoCard(
              imagePath: photos.isEmpty
                  ? null
                  : photos.last.imagePath,

              onTap: () {
                ref
                    .read(
                      photoProvider.notifier,
                    )
                    .capturePhoto();
              },
            ),

            const SizedBox(height: 25),

            const Text(
              "Today's Tasks",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount: tasks.length,

              itemBuilder: (context, index) {

                final task = tasks[index];

                return TaskCard(
                  title: task.title,

                  completed: task.completed,

                  onTap: () {

                    ref
                        .read(
                          challengeProvider.notifier,
                        )
                        .toggleTask(index);
                  },
                );
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
