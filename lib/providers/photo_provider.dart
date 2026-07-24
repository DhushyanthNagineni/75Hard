import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

import '../models/photo_model.dart';
import 'challenge_provider.dart';

class PhotoNotifier extends StateNotifier<List<PhotoModel>> {

  final Box<PhotoModel> photoBox;
  final Ref ref;

  PhotoNotifier(
    this.photoBox,
    this.ref,
  ) : super([]) {
    loadPhotos();
  }

  void loadPhotos() {
    state = photoBox.values.toList();
  }

  void resetPhotos() {
    photoBox.clear();
    state = [];
  }

  Future<void> capturePhoto() async {

    final picker = ImagePicker();

    final XFile? image =
        await picker.pickImage(
      source: ImageSource.camera,
    );

    if (image == null) return;

    final photo = PhotoModel(
      imagePath: image.path,
      capturedAt: DateTime.now(),
    );

    await photoBox.add(photo);

    ref
        .read(challengeProvider.notifier)
        .setPhotoTask(true);

    state = photoBox.values.toList();
  }
}

final photoProvider =
    StateNotifierProvider<PhotoNotifier,
        List<PhotoModel>>((ref) {

  final box =
      Hive.box<PhotoModel>('photoBox');

  return PhotoNotifier(
    box,
    ref,
  );
});