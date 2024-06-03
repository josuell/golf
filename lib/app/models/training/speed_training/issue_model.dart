import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';

class IssueModel {
  final int id;
  final String title;
  final String imageUrl;
  IssueDetailsModel? details;

  IssueModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}
