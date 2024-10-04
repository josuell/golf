class VideoModel {
  final String? title;
  final String? videoUrl;
  final String? thumbnail;
  final String uuid;
  final int? duration;
  bool isPlaying = false;
  bool? isViewed;
  final String? drill;
  final String? goal;

  VideoModel({
    this.title,
    this.videoUrl,
    this.thumbnail,
    required this.uuid,
    this.duration,
    this.isViewed = false,
    this.drill,
    this.goal,
  });

  factory VideoModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return VideoModel(
        title: "",
        videoUrl: "",
        thumbnail: "",
        uuid: "",
        duration: 0,
        goal: "",
        drill: "",
      );
    }
    return VideoModel(
      title: json["title"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      uuid: json["uuid"] ?? "",
      duration: json["duration"] ?? 0,
      drill: json["drill"] ?? "",
      goal: json["objectif"] ?? "",
    );
  }
}
