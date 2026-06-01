import 'package:flutter/material.dart';

class ProgressHeader extends StatelessWidget {

  final int currentDay;
  final int completedTasks;
  final int totalTasks;
  final double progress;

  const ProgressHeader({
    super.key,
    required this.currentDay,
    required this.completedTasks,
    required this.totalTasks,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          "DAY $currentDay / 75",
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          "$completedTasks / $totalTasks Tasks Completed",
          style: const TextStyle(
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 12),

        LinearProgressIndicator(
          value: progress,
          minHeight: 12,
          borderRadius: BorderRadius.circular(12),
        ),

        const SizedBox(height: 8),

        Text(
          "${(progress * 100).toInt()}% Complete",
        ),
      ],
    );
  }
}