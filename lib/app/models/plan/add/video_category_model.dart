class VideoCategoryModel {
  final int id;
  final String uuid;
  final String title;
  final String category;
  final bool? hasSubTheme;
  final bool? hasUnderSubTheme;

  VideoCategoryModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.category,
    this.hasSubTheme = true,
    this.hasUnderSubTheme = true,
  });

  // Factory constructor to create a Video object from JSON
  factory VideoCategoryModel.fromJson(Map<String, dynamic> json) {
    return VideoCategoryModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
      category: json['category'],
      hasSubTheme: json['subTheme'] ?? true,
      hasUnderSubTheme: json['underSubTheme'] ?? true,
    );
  }
}
