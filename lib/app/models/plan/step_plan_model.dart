class StepPlanModel {
  int id;
  String uuid;
  String title;
  String thumbnail;
  String category;
  List<UnderSubThemeModel> underSubTheme;

  StepPlanModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.thumbnail,
    required this.category,
    required this.underSubTheme,
  });

  factory StepPlanModel.fromJson(Map<String, dynamic> json) {
    return StepPlanModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      category: json['category'],
      underSubTheme: (json['underSubTheme'] as List)
          .map((e) => UnderSubThemeModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
      'thumbnail': thumbnail,
      'category': category,
      'underSubTheme': underSubTheme.map((e) => e.toJson()).toList(),
    };
  }
}

class UnderSubThemeModel {
  int id;
  String uuid;
  String title;
  int? videoId;
  String videoUuid;
  String? videoTitle;
  String videoUrl;
  String videoThumbnail;
  String? videoDuration;

  UnderSubThemeModel({
    required this.id,
    required this.uuid,
    required this.title,
    this.videoId,
    required this.videoUuid,
    this.videoTitle,
    required this.videoUrl,
    required this.videoThumbnail,
    this.videoDuration,
  });

  factory UnderSubThemeModel.fromJson(Map<String, dynamic> json) {
    return UnderSubThemeModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
      videoId: json['videoId'],
      videoUuid: json['videoUuid'],
      videoTitle: json['videoTitle'],
      videoUrl: json['videoUrl'],
      videoThumbnail: json['videoThumbnail'],
      videoDuration: json['videoDuration'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
      'videoId': videoId,
      'videoUuid': videoUuid,
      'videoTitle': videoTitle,
      'videoUrl': videoUrl,
      'videoThumbnail': videoThumbnail,
      'videoDuration': videoDuration,
    };
  }
}