class FoulModel {
  final int id;
  final String title;
  final String poster;

  FoulModel({
    required this.id,
    required this.title,
    required this.poster,
  });

  factory FoulModel.fromJson(Map<String, dynamic> json) {
    return FoulModel(
      id: json["id"] ?? "",
      title: json["title"] ?? "",
      poster: json["poster"] ?? "",
    );
  }
}
