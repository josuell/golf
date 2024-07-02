class VideoModel {
  final String? title;
  final String? videoUrl;
  final String? thumbnail;
  final String uuid;
  final int? duration;
  bool isPlaying = false;
  bool? isViewed;

  VideoModel({
    this.title,
    this.videoUrl,
    this.thumbnail,
    required this.uuid,
    this.duration,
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
