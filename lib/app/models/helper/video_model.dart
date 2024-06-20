class VideoModel {
  final String title;
  final String videoUrl;
  final String thumbnail;
  final String uuid;
  final int duration;
  bool? isViewed;

  VideoModel({
    required this.title,
    required this.videoUrl,
    required this.thumbnail,
    required this.uuid,
    required this.duration,
    this.isViewed,
  });

  factory VideoModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return VideoModel(
        title: "",
        videoUrl: "",
        thumbnail: "",
        uuid: "",
        duration: 0,
      );
    }
    return VideoModel(
      title: json["title"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      uuid: json["uuid"] ?? "",
      duration: json["duration"] ?? 0,
    );
  }
}
