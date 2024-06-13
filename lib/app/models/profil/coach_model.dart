class CoachModel {
  final String imageUrl;
  final String fullname;

  CoachModel({
    required this.imageUrl,
    required this.fullname,
  });

  factory CoachModel.fromJson(Map<String, dynamic> json) {
    return CoachModel(
      fullname: json["fullname"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}
