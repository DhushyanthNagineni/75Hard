import 'package:hive/hive.dart';

part 'photo_model.g.dart';

@HiveType(typeId: 3)
class PhotoModel extends HiveObject {

  @HiveField(0)
  String imagePath;

  @HiveField(1)
  DateTime capturedAt;

  PhotoModel({
    required this.imagePath,
    required this.capturedAt,
  });
}