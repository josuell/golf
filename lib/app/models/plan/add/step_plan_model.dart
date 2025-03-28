class StepPlanModel {
  int? id;
  String? uuid;
  String? title;
  String? thumbnail;
  String? category;
  List<String> informations;
  List<UnderSubThemeModel> underSubTheme;

  StepPlanModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.thumbnail,
    required this.category,
    required this.informations,
    required this.underSubTheme,
  });

  factory StepPlanModel.fromJson(Map<String, dynamic> json) {
    return StepPlanModel(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      thumbnail: json['thumbnail'] ?? "",
      category: json['category'] ?? "'",
      informations: List<String>.from(json['informations']),
      underSubTheme: (json['underSubTheme'] as List).map((e) => UnderSubThemeModel.fromJson(e)).toList(),
    );
  }

  int get totalVideoDuration {
    return underSubTheme.fold(0, (sum, item) => sum + item.videoDuration!);
  }
}

class UnderSubThemeModel {
  int? id;
  String? uuid;
  String? title;
  int? videoId;
  String? videoUuid;
  String? videoTitle;
  String? videoUrl;
  String? videoThumbnail;
  int? videoDuration;
  bool? isEnabled;

  UnderSubThemeModel({
    this.id,
    this.uuid,
    this.title,
    this.videoId,
    this.videoUuid,
    this.videoTitle,
    this.videoUrl,
    this.videoThumbnail,
    this.videoDuration,
    this.isEnabled = true,
  });

  factory UnderSubThemeModel.fromJson(Map<String, dynamic> json) {
    return UnderSubThemeModel(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? "",
      title: json['title'] ?? "",
      videoId: json['videoId'] ?? 0,
      videoUuid: json['videoUuid'] ?? "",
      videoTitle: json['videoTitle'] ?? "",
      videoUrl: json['videoUrl'] ?? "",
      videoThumbnail: json['videoThumbnail'] ?? "",
      videoDuration: json['videoDuration'] ?? 0,
      isEnabled: json['isEnabled'] ?? false,
    );
  }
}
