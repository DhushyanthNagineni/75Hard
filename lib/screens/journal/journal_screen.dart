import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/journal_provider.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() =>
      _JournalScreenState();
}

class _JournalScreenState
    extends ConsumerState<JournalScreen> {

  final controller =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    final entries =
        ref.watch(journalProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Journal"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: controller,

              maxLines: 4,

              decoration:
                  const InputDecoration(
                hintText:
                    "Write today's thoughts...",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () async {

                  await ref
                      .read(
                          journalProvider
                              .notifier)
                      .addEntry(
                        controller.text,
                      );

                  controller.clear();
                },

                child: const Text(
                  "Save Entry",
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(

                itemCount: entries.length,

                itemBuilder:
                    (context, index) {

                  final entry =
                      entries[index];

                  return Card(
                    margin:
                        const EdgeInsets.only(
                      bottom: 12,
                    ),

                    child: ListTile(

                      title:
                          Text(entry.note),

                      subtitle: Text(
                        entry.date
                            .toString(),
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