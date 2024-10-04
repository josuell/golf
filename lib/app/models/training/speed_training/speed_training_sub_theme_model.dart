import 'package:inside_golf_mobile/app/models/training/speed_training/issue_model.dart';

class SpeedTrainingSubThemeModel {
  final int id;
  final String uuid;
  final String title;
  final String imageUrl;
  List<IssueModel>? issues;

  SpeedTrainingSubThemeModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.imageUrl,
  });

  factory SpeedTrainingSubThemeModel.fromJson(Map<String, dynamic> json) {
    return SpeedTrainingSubThemeModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
    );
  }
}
