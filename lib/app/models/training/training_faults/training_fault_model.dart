class TrainingFaultModel {
  final int? id;
  final String? uuid;
  final String? title;
  final String? poster;

  TrainingFaultModel({
    this.id,
    this.uuid,
    this.title,
    this.poster,
  });

  factory TrainingFaultModel.fromJson(Map<String, dynamic> json) {
    return TrainingFaultModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      title: json["title"] ?? "",
      poster: json["poster"] ?? "",
    );
  }
}
