class FaultModel {
  final int id;
  final String title;
  final String poster;

  FaultModel({
    required this.id,
    required this.title,
    required this.poster,
  });

  factory FaultModel.fromJson(Map<String, dynamic> json) {
    return FaultModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      poster: json["poster"] ?? "",
    );
  }
}
