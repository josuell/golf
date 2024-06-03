class ProgramPlanModel {
  final int id;
  final String name;
  final List<String> improvements;
  final String imageUrl;

  ProgramPlanModel({
    required this.id,
    required this.name,
    required this.improvements,
    required this.imageUrl,
  });

  factory ProgramPlanModel.fromJson(Map<String, dynamic> json) {
    return ProgramPlanModel(
      id: json["id"],
      name: json["name"],
      improvements: List<String>.from(json["improvements"] as List),
      imageUrl: json["imageUrl"],
    );
  }
}
