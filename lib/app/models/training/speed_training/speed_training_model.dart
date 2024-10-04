import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_sub_theme_model.dart';

class SpeedTrainingModel {
  final int id;
  final String uuid;
  final String imageUrl;
  final String title;
  final bool isActive;
  List<SpeedTrainingSubThemeModel>? subThemes;

  SpeedTrainingModel({
    required this.id,
    required this.uuid,
    required this.imageUrl,
    required this.title,
    required this.isActive,
  });

  factory SpeedTrainingModel.fromJson(Map<String, dynamic> json) {
    return SpeedTrainingModel(
      id: json["id"] ?? 0,
      uuid: json["uuid"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      title: json["title"] ?? "",
      isActive: json["isActive"] ?? "",
    );
  }
}
