class VideoModel {
  final String videoUrl;
  final String thumbnail;

  VideoModel({
    required this.videoUrl,
    required this.thumbnail,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      videoUrl: json["videoUrl"],
      thumbnail: json["thumbnail"],
    );
  }
}
