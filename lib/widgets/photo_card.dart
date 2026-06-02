import 'dart:io';
import 'package:flutter/material.dart';

class PhotoCard extends StatelessWidget {

  final String? imagePath;
  final VoidCallback onTap;

  const PhotoCard({
    super.key,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Row(
              children: [

                Icon(Icons.camera_alt),

                SizedBox(width: 8),

                Text(
                  "Progress Photo",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            if (imagePath != null)

              ClipRRect(
                borderRadius:
                    BorderRadius.circular(16),

                child: Image.file(
                      File(imagePath!),
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    )
                                  )

            else

              Container(
                width: double.infinity,
                height: 220,

                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(16),

                  color: Colors.grey.shade900,
                ),

                child: const Center(
                  child: Text(
                    "No Photo Yet",
                  ),
                ),
              ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: onTap,

                icon: const Icon(
                  Icons.camera_alt,
                ),

                label: Text(
                  imagePath == null
                      ? "Add Photo"
                      : "Update Photo",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}