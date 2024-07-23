import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

class IssueSolution {
  final int id;
  final String title;
  final List<String> description;
  final VideoModel video;
  final String uuid;

  IssueSolution({
    required this.id,
    required this.title,
    required this.description,
    required this.uuid,
    required this.video,
  });

  factory IssueSolution.fromJson(Map<String, dynamic> json) {
    return IssueSolution(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: List<String>.from(json["description"] as List),
      video: VideoModel.fromJson(json["video"]),
      uuid: json["uuid"] ?? "",
    );
  }
}
