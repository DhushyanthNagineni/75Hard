import 'package:flutter/material.dart';

class FailureScreen
    extends StatelessWidget {

  final int dayReached;

  const FailureScreen({
    super.key,
    required this.dayReached,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Padding(
          padding:
              const EdgeInsets.all(20),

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
                height: 10,
              ),

              Text(
                "You reached Day $dayReached",
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                "Back to Day 1.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}