import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {

  final String title;
  final bool completed;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.title,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(

        onTap: onTap,

        leading: Icon(
          completed
              ? Icons.check_circle
              : Icons.circle_outlined,

          color:
              completed ? Colors.green : Colors.grey,
        ),

        title: Text(title),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}