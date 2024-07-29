class PlanCreatedModel {
  final String date;
  final dynamic duration;
  final String navigation;
  final String sector;
  final String theme;
  final String video;

  PlanCreatedModel({
    required this.date,
    required this.duration,
    required this.navigation,
    required this.sector,
    required this.theme,
    required this.video,
  });

  factory PlanCreatedModel.fromJson(Map<String, dynamic> json) {
    return PlanCreatedModel(
      date: json['date'],
      duration: json['duration'],
      navigation: json['navigation'],
      sector: json['sector'],
      theme: json['theme'],
      video: json['video'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'duration': duration,
      'navigation': navigation,
      'sector': sector,
      'theme': theme,
      'video': video,
    };
  }
}
