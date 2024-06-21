class VideoModel {
  final int? id;
  final String? title;
  final String? videoUrl;
  final String? thumbnail;
  final int? duration;
  final String? uuid;
  final String? description;

  VideoModel({
    this.id,
    this.title,
    this.videoUrl,
    this.thumbnail,
    this.duration,
    this.uuid,
    this.description,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      duration: json["duration"] ?? "",
      uuid: json["uuid"] ?? "",
      description: json["description"] ?? "",
    );
  }
}
