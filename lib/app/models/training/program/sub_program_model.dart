class SubProgramModel {
  final int id;
  final String name;
  final String description;
  final String imageUrl;

  SubProgramModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  factory SubProgramModel.fromJson(Map<String, dynamic> json) {
    return SubProgramModel(
        id: json["id"],
        name: json["name"],
        imageUrl: json["imageUrl"],
        description: json["description"]);
  }
}
