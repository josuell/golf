import 'package:inside_golf_mobile/app/constants/enum.dart';

class PlanDetailsModel {
  int? id;
  String? uuid;
  String? durationString;
  String? sectorUuid;
  String? themeUuid;
  String? sector;
  String? theme;
  String? videoUuid;
  String? videoTitle;
  String? videoThumbnail;
  int? videoDuration;
  DateTime? trainingHourly;
  String? videoUrl;
  int? duration;
  bool? isWeekly;
  String? navigation;
  TrainingType? trainingType;

  PlanDetailsModel({
    this.id,
    this.uuid,
    this.durationString,
    this.sectorUuid,
    this.themeUuid,
    this.sector = "",
    this.theme,
    this.videoUuid,
    this.videoTitle,
    this.videoThumbnail,
    this.videoDuration,
    this.trainingHourly,
    this.duration,
    this.videoUrl,
    this.isWeekly = false,
    this.navigation,
    this.trainingType,
  });

  PlanDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json["trainingId"];
    uuid = json["trainingUuid"];
    durationString = json["trainingDuration"];
    sectorUuid = json["sectorUuid"];
    themeUuid = json["themeUuid"];
    sector = json["sector"] ?? "";
    theme = json["theme"] ?? "";
    videoUuid = json["videoUuid"];
    videoTitle = json["videoTitle"];
    videoThumbnail = json["videoThumbnail"];
    videoDuration = json["videoDuration"];
    trainingHourly = DateTime.tryParse(json["trainingHourly"]);
    videoUrl = json["videoUrl"];
    duration = json["trainingDurationSecond"];
    isWeekly = json["isWeekly"];
    navigation = json["navigation"];
    trainingType = navigationType(json["navigationId"]);
  }

  TrainingType navigationType(int navigationIndex) {
    switch (navigationIndex) {
      case 1:
        return TrainingType.practice;
      case 2:
        return TrainingType.parcours;
      case 3:
        return TrainingType.physics;
      case 4:
        return TrainingType.other;
      default:
        return TrainingType.practice;
    }
  }

  Map<String, dynamic> toJson(bool isWeekly) {
    if (!this.isWeekly! && isWeekly) {
      isWeekly = false;
    }
    return {
      'uuid': uuid,
      'isWeekly': isWeekly,
    };
  }
}
