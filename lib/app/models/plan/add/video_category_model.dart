class VideoCategoryModel {
  final int id;
  final String uuid;
  final String title;
  final String category;

  VideoCategoryModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.category,
  });

  // Factory constructor to create a Video object from JSON
  factory VideoCategoryModel.fromJson(Map<String, dynamic> json) {
    return VideoCategoryModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
      category: json['category'],
    );
  }

  // Method to convert a Video object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
      'category': category,
    };
  }
}
