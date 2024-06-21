import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';

class VideoCategoryModel {
  final int id;
  final String title;
  final String imageUrl;
  CategoryType? categoryType;
  List<VideoModel> videos = [];

  VideoCategoryModel({
    required this.id,
    required this.title,
    this.categoryType,
    required this.imageUrl,
  });

  setCategoryType(CategoryType categoryType) {
    this.categoryType = categoryType;
  }

  factory VideoCategoryModel.fromJson(Map<String, dynamic> json,
      {CategoryType? categoryType}) {
    return VideoCategoryModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      categoryType: categoryType ?? CategoryType.other,
    );
  }
}

enum CategoryType { free, pro, top, other }
