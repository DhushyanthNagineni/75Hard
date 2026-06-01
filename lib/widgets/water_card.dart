import 'package:flutter/material.dart';

class WaterCard extends StatelessWidget {

  final int currentMl;
  final int goalMl;

  final VoidCallback add250;
  final VoidCallback add500;

  const WaterCard({
    super.key,
    required this.currentMl,
    required this.goalMl,
    required this.add250,
    required this.add500,
  });

  @override
  Widget build(BuildContext context) {

    final double progress =
      goalMl == 0 ? 0.0 : currentMl / goalMl;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            const Text(
              "💧 Water Intake",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "$currentMl ml / $goalMl ml",
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: progress,
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: [

                ElevatedButton(
                  onPressed: add250,
                  child: const Text(
                    "+250ml",
                  ),
                ),

                ElevatedButton(
                  onPressed: add500,
                  child: const Text(
                    "+500ml",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}