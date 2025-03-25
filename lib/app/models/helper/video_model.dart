import 'package:inside_golf_mobile/app/models/helper/date_time_zone_model.dart';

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
  final DateTimeZoneModel? dateTimeZoneModel;
  bool? isFavorite;
  bool? isEnabled = false;

  VideoModel({
    this.title,
    this.videoUrl,
    this.thumbnail,
    required this.uuid,
    this.duration,
    this.isViewed = false,
    this.drill,
    this.goal,
    this.dateTimeZoneModel,
    this.isFavorite = false,
    this.isEnabled = false,
  });

  set setFavorite(bool isFavorite) {
    this.isFavorite = isFavorite;
  }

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
        dateTimeZoneModel: DateTimeZoneModel.fromJson(null),
        isFavorite: false,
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
      isFavorite: json["isFavorite"] ?? false,
      isEnabled: json["isEnabled"] ?? false,
      dateTimeZoneModel: (json['createAt'] == null) ? DateTimeZoneModel.fromJson(null) : DateTimeZoneModel.fromJson(json["createdAt"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "videoUrl": videoUrl,
      "thumbnail": thumbnail,
      "uuid": uuid,
      "duration": duration,
      "isPlaying": isPlaying,
      "isViewed": isViewed,
      "drill": drill,
      "goal": goal,
      "dateTimeZoneModel": dateTimeZoneModel?.toJson(),
      "isFavorite": isFavorite,
      "isEnabled": isEnabled,
    };
  }
}
