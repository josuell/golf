import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';

class FreeCategoryModel {
  final int? id;
  final String? title;
  final String? imageUrl;
  final String? description;
  final CategoryType? categoryType;
  List<VideoModel>? videos = [];

  FreeCategoryModel({
    this.id,
    this.title,
    this.categoryType,
    this.imageUrl,
    this.description,
    this.videos,
  });

  factory FreeCategoryModel.fromJson(Map<String, dynamic> json) {
    return FreeCategoryModel(
      id: json["id"] ?? 0,
      title: json["name"] ?? "",
      imageUrl: json["thumbnail"] ?? "",
      description: json["description"] ?? "",
      categoryType: CategoryType.free,
      videos: json["video"] != null
          ? (json["video"] as List)
              .map((e) => VideoModel.fromJson(json))
              .toList()
          : [],
    );
  }
}
