class ProgressionVideoModel {
  String? uuid;
  String? videoUrl;
  String? videoThumbnail;
  String? filename;

  ProgressionVideoModel({
    this.uuid,
    this.filename,
    this.videoUrl,
    this.videoThumbnail,
  });

  factory ProgressionVideoModel.fromJson(Map<String, dynamic> json) {
    return ProgressionVideoModel(
      uuid: json['uuid'] ?? "",
      filename: json['name'] ?? "",
      videoUrl: json['videoUrl'],
      videoThumbnail: json['thumbnail'],
    );
  }
}
