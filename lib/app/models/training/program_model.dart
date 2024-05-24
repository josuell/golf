class ProgramModel {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> specifications;

  ProgramModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.specifications,
  });

  factory ProgramModel.fromJson(Map<String, dynamic> json) {
    return ProgramModel(
        id: json["id"],
        name: json["name"],
        imageUrl: json["imageUrl"],
        specifications: List<String>.from(json["specifications"] as List));
  }
}
