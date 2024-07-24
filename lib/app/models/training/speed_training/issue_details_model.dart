import 'package:inside_golf_mobile/app/models/training/speed_training/issue_solution_model.dart';

class IssueDetailsModel {
  final String subTitle;
  final String? description;
  final List<IssueSolution> solutions;
  final String videoUrl;
  final String thumbnail;
  final String uuid;

  IssueDetailsModel({
    required this.subTitle,
    this.description = "",
    required this.solutions,
    required this.videoUrl,
    required this.thumbnail,
    required this.uuid,
  });

  factory IssueDetailsModel.fromJson(Map<String, dynamic> json) {
    return IssueDetailsModel(
      subTitle: json["subTitle"] ?? "",
      description: json["description"] ?? "",
      videoUrl: json["videoUrl"] ?? "",
      thumbnail: json["thumbnail"] ?? "",
      solutions: (json["solutions"] as List)
          .map((e) => IssueSolution.fromJson(e))
          .toList(),
      uuid: json["uuid"] ?? "",
    );
  }
}
