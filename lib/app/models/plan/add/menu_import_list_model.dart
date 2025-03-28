import 'dart:convert';

class MenuImportListModel {
  final int id;
  final String uuid;
  final String title;
  final bool? isFavorite;
  final String? category;

  MenuImportListModel({
    required this.id,
    required this.uuid,
    required this.title,
    this.isFavorite = false,
    this.category = "",
  });

  factory MenuImportListModel.fromJson(Map<String, dynamic> json) {
    return MenuImportListModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
      isFavorite: json['isFavorite'] ?? false,
      category: json['value'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid.toString(),
      'title': title.toString(),
      'isFavorite': isFavorite,
      'value': category.toString(),
    };
  }

  String toJsonString() {
    return json.encode(toJson());
  }
}
