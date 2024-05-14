class HomePageParameter {
  final String? title;
  final List<dynamic> description;
  final String imageUrl;
  final String videoUrl;

  HomePageParameter({
    this.title,
    required this.description,
    required this.imageUrl,
    required this.videoUrl,
  });

  factory HomePageParameter.fromJson(Map<String, dynamic> json) {
    return HomePageParameter(
        title: json["title"],
        description: json["description"] ?? [],
        imageUrl: json["imageUrl"] ?? "",
        videoUrl: json["videoUrl"] ?? "");
  }
}
