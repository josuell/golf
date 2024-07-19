class PlanDetailsModel {
  final int? id;
  final String? uuid;
  final String? duration;
  final String? sectorUuid;
  final String? themeUuid;
  final String? sector;
  final String? theme;
  final String? videoUuid;
  final String? videoTitle;
  final String? videoThumbnail;
  final int? videoDuration;

  PlanDetailsModel({
    this.id,
    this.uuid,
    this.duration,
    this.sectorUuid,
    this.themeUuid,
    this.sector,
    this.theme,
    this.videoUuid,
    this.videoTitle,
    this.videoThumbnail,
    this.videoDuration,
  });

  factory PlanDetailsModel.fromJson(Map<String, dynamic> json) {
    return PlanDetailsModel(
      id: json["trainingId"],
      uuid: json["trainingUuid"],
      duration: json["trainingDuration"],
      sectorUuid: json["sectorUuid"],
      themeUuid: json["themeUuid"],
      sector: json["sector"],
      theme: json["theme"],
      videoUuid: json["videoUuid"],
      videoTitle: json["videoTitle"],
      videoThumbnail: json["videoThumbnail"],
      videoDuration: json["videoDuration"],
    );
  }
}
