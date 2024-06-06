class VideoModel {
  final String videoUrl;
  final String thumbnail;
  final String uuid;

  VideoModel({
    required this.videoUrl,
    required this.thumbnail,
    required this.uuid,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      uuid: json["uuid"] ?? "",
    );
  }
}
