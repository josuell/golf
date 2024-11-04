import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

class StepVideoModel extends VideoModel {
  final int id;
  bool isCompleted;

  StepVideoModel({
    required this.id,
    required super.title,
    required this.isCompleted,
    required super.duration,
    required super.isViewed,
    required super.videoUrl,
    required super.thumbnail,
    required super.uuid,
    super.isFavorite,
  });

  set setComplete(bool isCompleted) {
    this.isCompleted = isCompleted;
  }

  @override
  set setFavorite(bool isFavorite) {
    this.isFavorite = isFavorite;
  }

  factory StepVideoModel.fromJson(Map<String, dynamic> json) {
    return StepVideoModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      duration: json["duration"] ?? 0,
      isViewed: json["isViewed"] ?? false,
      isCompleted: json["isCompleted"] ?? false,
      thumbnail: json["thumbnail"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      uuid: json["uuid"] ?? "",
      isFavorite: json["isFavorite"] ?? false,
    );
  }
}
