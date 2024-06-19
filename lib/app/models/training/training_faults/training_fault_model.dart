class TrainingFaultModel {
  final int id;
  final String title;
  final String poster;

  TrainingFaultModel({
    required this.id,
    required this.title,
    required this.poster,
  });

  factory TrainingFaultModel.fromJson(Map<String, dynamic> json) {
    return TrainingFaultModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      poster: json["poster"] ?? "",
    );
  }
}
