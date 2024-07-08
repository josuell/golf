import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';

class CustomCategoryModel {
  final int id;
  final String title;
  final String imageUrl;
  CategoryType? categoryType;
  List<VideoModel> videos = [];

  CustomCategoryModel({
    required this.id,
    required this.title,
    this.categoryType,
    required this.imageUrl,
  });

  setCategoryType(CategoryType categoryType) {
    this.categoryType = categoryType;
  }

  factory CustomCategoryModel.fromJson(Map<String, dynamic> json) {
    return CustomCategoryModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      categoryType: CategoryType.custom,
    );
  }
}
