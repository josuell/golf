class PlanDetailsModel {
  final int? id;
  final String? uuid;
  final String? durationString;
  final String? sectorUuid;
  final String? themeUuid;
  final String? sector;
  final String? theme;
  final String? videoUuid;
  final String? videoTitle;
  final String? videoThumbnail;
  final int? videoDuration;
  final String? trainingHourly;
  final String? videoUrl;
  final int? duration;
  PlanDetailsModel({
    this.id,
    this.uuid,
    this.durationString,
    this.sectorUuid,
    this.themeUuid,
    this.sector,
    this.theme,
    this.videoUuid,
    this.videoTitle,
    this.videoThumbnail,
    this.videoDuration,
    this.trainingHourly,
    this.duration,
    this.videoUrl,
  });

  factory PlanDetailsModel.fromJson(Map<String, dynamic> json) {
    return PlanDetailsModel(
      id: json["trainingId"],
      uuid: json["trainingUuid"],
      durationString: json["trainingDuration"],
      sectorUuid: json["sectorUuid"],
      themeUuid: json["themeUuid"],
      sector: json["sector"],
      theme: json["theme"],
      videoUuid: json["videoUuid"],
      videoTitle: json["videoTitle"],
      videoThumbnail: json["videoThumbnail"],
      videoDuration: json["videoDuration"],
      trainingHourly: json["trainingHourly"],
      videoUrl: json["videoUrl"],
      duration: json["trainingDurationSecond"],
    );
  }
}
