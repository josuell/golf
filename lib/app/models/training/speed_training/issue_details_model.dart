import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';

class IssueDetailsModel {
  final String subTitle;
  final List<IssueSolution> solutions;
  final String videoUrl;
  final String thumbnail;

  IssueDetailsModel({
    required this.subTitle,
    required this.solutions,
    required this.videoUrl,
    required this.thumbnail,
  });

  factory IssueDetailsModel.fromJson(Map<String, dynamic> json) {
    return IssueDetailsModel(
        subTitle: json["subTitle"] ?? "",
        videoUrl: json["videoUrl"],
        thumbnail: json["thumbnail"],
        solutions: (json["solutions"] as List)
            .map((e) => IssueSolution.fromJson(e))
            .toList());
  }
}
