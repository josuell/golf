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
  DateTime? trainingDateTime;
  String? videoUrl;
  int? duration;
  String? drill;
  String? objectif;
  TrainingSuccessfulStatus? successfulStatus;
  bool? hasBegan;
  bool? isCompleted;
  int? trainingRemainingDuration;
  bool? isWeekly;
  String? navigation;
  bool? isEnabled;
  PlanTrainingType? trainingType;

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
    this.trainingDateTime,
    this.duration,
    this.drill,
    this.objectif,
    this.videoUrl,
    this.successfulStatus = TrainingSuccessfulStatus.uncompleted,
    this.hasBegan = false,
    this.isCompleted = false,
    this.trainingRemainingDuration = 0,
    this.isWeekly = false,
    this.navigation,
    this.trainingType,
    this.isEnabled = false,
  });

  PlanDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    uuid = json["uuid"];
    durationString = json["trainingDuration"];
    sectorUuid = json["sectorUuid"];
    themeUuid = json["themeUuid"];
    sector = json["sector"] ?? "";
    theme = json["theme"] ?? "";
    videoUuid = json["videoUuid"];
    videoTitle = json["videoTitle"];
    videoThumbnail = json["videoThumbnail"];
    videoDuration = json["videoDuration"];
    trainingDateTime = DateTime.tryParse(json["trainingHourly"]);
    videoUrl = json["videoUrl"];
    duration = json["trainingDurationSecond"];
    drill = json["drill"] ?? "";
    objectif = json["objectif"] ?? "";
    successfulStatus = trainingStatus(json["isSuccessful"]);
    hasBegan = json["hasBegan"] ?? false;
    isCompleted = json["isCompleted"] ?? false;
    trainingRemainingDuration = json["trainingRemainingDuration"] ?? 0;
    isWeekly = json["isWeekly"];
    navigation = json["navigation"];
    isEnabled = json["isEnabled"] ?? false;
    trainingType = navigationType(json["navigationId"]);
  }

  set setSuccessfulStatus(TrainingSuccessfulStatus successfulStatus) {
    this.successfulStatus = successfulStatus;
  }

  TrainingSuccessfulStatus trainingStatus(bool? status) {
    switch (status) {
      case true:
        return TrainingSuccessfulStatus.success;
      case false:
        return TrainingSuccessfulStatus.failed;
      case null:
        return TrainingSuccessfulStatus.uncompleted;
      default:
        return TrainingSuccessfulStatus.uncompleted;
    }
  }

  PlanTrainingType navigationType(int navigationIndex) {
    switch (navigationIndex) {
      case 1:
        return PlanTrainingType.practice;
      case 2:
        return PlanTrainingType.parcours;
      case 3:
        return PlanTrainingType.physics;
      case 4:
        return PlanTrainingType.other;
      default:
        return PlanTrainingType.practice;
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
