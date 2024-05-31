class MorphotypeDetails {
  final int id;
  final String description;
  final String videoUrl;
  final String thumbnail;
  factory MorphotypeDetails.fromJson(Map<String, dynamic> json) {
    return MorphotypeDetails(
        id: json["id"] ?? 0,
        description: json["description"] ?? "",
        videoUrl: json["videoUrl"] ?? "",
        thumbnail: json["thumbnail"] ?? "");
  }

  MorphotypeDetails({
    required this.id,
    required this.description,
    required this.videoUrl,
    required this.thumbnail,
  });
}
