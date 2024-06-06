class IssueSolution {
  final int id;
  final String title;
  final List<String> description;
  final String videoUrl;
  final String thumbnail;
  final String uuid;

  IssueSolution({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
    required this.uuid,
  });

  factory IssueSolution.fromJson(Map<String, dynamic> json) {
    return IssueSolution(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: List<String>.from(json["description"] as List),
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      uuid: json["uuid"] ?? "",
    );
  }
}
