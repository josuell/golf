class TrainingVideoCategories {
  int? id;
  String? uuid;
  String? title;
  String? imageUrl;

  TrainingVideoCategories(
      {required this.id,
      required this.uuid,
      required this.title,
      required this.imageUrl});

  factory TrainingVideoCategories.fromJson(Map<String, dynamic> json) {
    return TrainingVideoCategories(
        id: json['id'] ?? 0,
        uuid: json['uuid'] ?? '',
        title: json['title'] ?? '',
        imageUrl: json['imageUrl'] ?? '');
  }
}
