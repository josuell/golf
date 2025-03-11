import 'dart:convert';

class MenuImportListModel {
  final int id;
  final String uuid;
  final String title;

  MenuImportListModel({
    required this.id,
    required this.uuid,
    required this.title,
  });

  factory MenuImportListModel.fromJson(Map<String, dynamic> json) {
    return MenuImportListModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid.toString(),
      'title': title.toString(),
    };
  }

  String toJsonString() {
    return json.encode(toJson());
  }
}
