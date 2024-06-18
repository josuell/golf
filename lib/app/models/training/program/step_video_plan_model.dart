class StepVideoModel {
  final int id;
  final String title;
  final int duration;
  final bool isViewed;
  final bool isCompleted;
  final String thumbnail;
  final String videoUrl;
  final String uuid;

  StepVideoModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.isViewed,
    required this.isCompleted,
    required this.thumbnail,
    required this.videoUrl,
    required this.uuid,
  });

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
    );
  }
}
