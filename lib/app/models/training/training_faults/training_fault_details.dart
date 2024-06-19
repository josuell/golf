class TrainingFaultDetailsModel {
  final int id;
  final String uuid;
  final String title;
  final String subTitle;
  final String description;
  final String videoUrl;
  final String thumbnail;
  final List<Solution> solutions;

  TrainingFaultDetailsModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
    required this.solutions,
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
      solutions:
          (json["solutions"] as List).map((e) => Solution.fromJson(e)).toList(),
    );
  }
}

class Solution {
  final int id;
  final String uuid;
  final String title;
  final String thumbnail;
  final String videoUrl;
  final List<String> description;

  Solution({
    required this.videoUrl,
    required this.id,
    required this.uuid,
    required this.title,
    required this.description,
    required this.thumbnail,
  });

  factory Solution.fromJson(Map<String, dynamic> json) {
    return Solution(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      videoUrl: json['videoUrl'] ?? "",
      description: List<String>.from(json['description'] ?? []),
      thumbnail: json['thumbnail'] ?? "",
    );
  }
}
