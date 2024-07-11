import 'package:inside_golf_mobile/app/models/training/speed_training/issue_details_model.dart';

class IssueModel {
  final int id;
  final String uuid;
  final String title;
  final String imageUrl;
  IssueDetailsModel? details;

  IssueModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.imageUrl,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}
