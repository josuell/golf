class MorphotypeCategoryModel {
  final int? id;
  final String? uuid;
  final String title;
  final String imageUrl;

  MorphotypeCategoryModel({
    this.id,
    this.uuid,
    required this.title,
    required this.imageUrl,
  });

  factory MorphotypeCategoryModel.fromJson(Map<String, dynamic> json) {
    return MorphotypeCategoryModel(
      id: json["id"],
      uuid: json["uuid"],
      title: json["title"],
      imageUrl: json["imageUrl"],
    );
  }
}
