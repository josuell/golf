import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';

class CustomSectionModel {
  final int id;
  final String uuid;
  final String title;
  final String description;
  List<CustomCategoryModel>? videoCategories = [];

  CustomSectionModel({
    required this.id,
    required this.uuid,
    required this.title,
    required this.description,
    required this.videoCategories,
  });

  factory CustomSectionModel.fromJson(Map<String, dynamic> json) {
    return CustomSectionModel(
      id: json['id'] ?? 0,
      uuid: json['uuid'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      videoCategories: (json['trainingVideoCategories'] as List)
          .map((json) => CustomCategoryModel.fromJson(json))
          .toList(),
    );
  }
}
