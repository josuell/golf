import 'package:inside_golf_mobile/app/models/training/customSection/custom_section_video_categories_model.dart';

class CustomSectionModel {
  final int id;
  final String uuid;
  final String title;
  final String description;
  final List<TrainingVideoCategories>? trainingVideoCategories;

  CustomSectionModel(
      {required this.id,
      required this.uuid,
      required this.title,
      required this.description,
      required this.trainingVideoCategories});

  factory CustomSectionModel.fromJson(Map<String, dynamic> json) {
    return CustomSectionModel(
        id: json['id'] ?? 0,
        uuid: json['uuid'] ?? '',
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        trainingVideoCategories: List<TrainingVideoCategories>.from(
            json['trainingVideoCategories'] ?? []));
  }
}
