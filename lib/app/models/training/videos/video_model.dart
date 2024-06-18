class VideoModel {
  final int id;
  final String title;
  final String videoUrl;
  final String thumbnail;
  final int duration;
  final String uuid;

  VideoModel({
    required this.id,
    required this.title,
    required this.videoUrl,
    required this.thumbnail,
    required this.duration,
    required this.uuid,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json["id"],
      title: json["title"],
      videoUrl: json["videoUrl"],
      thumbnail: json["thumbnail"],
      duration: json["duration"],
      uuid: json["uuid"],
    );
  }
}
