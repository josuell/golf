import 'package:inside_golf_mobile/app/models/helper/video_model.dart';

class TrainingFaultDetailsModel {
  final int? id;
  final String? uuid;
  final String? title;
  final String? subTitle;
  final String? description;
  final String? videoUrl;
  final String? thumbnail;
  List<SolutionModel>? solutions = [];

  TrainingFaultDetailsModel({
    this.id,
    this.uuid,
    this.title,
    this.subTitle,
    this.description,
    this.videoUrl,
    this.thumbnail,
    this.solutions,
  });

  factory TrainingFaultDetailsModel.fromJson(Map<String, dynamic> json) {
    return TrainingFaultDetailsModel(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      subTitle: json['subTitle'] ?? "",
      description: json['description'] ?? "",
      videoUrl: json['videoUrl'] ?? "",
      thumbnail: json['thumbnail'] ?? "",
      solutions: (json["solutions"] as List)
          .map((e) => SolutionModel.fromJson(e))
          .toList(),
    );
  }
}

class SolutionModel {
  final int id;
  final String uuid;
  final String title;
  final List<String> description;
  final VideoModel video;

  SolutionModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.description,
    required this.video,
  });

  factory SolutionModel.fromJson(Map<String, dynamic> json) {
    return SolutionModel(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      description: List<String>.from(json['description'] ?? []),
      video: VideoModel.fromJson(
        json["video"],
      ),
    );
  }
}
