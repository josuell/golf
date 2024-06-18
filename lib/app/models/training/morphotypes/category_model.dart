import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_model.dart';

class MorphotypeCategoryModel {
  final int id;
  final String title;
  final String imageUrl;
  List<MorphotypeModel>? morphotypes;
  MorphotypeCategoryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });
  factory MorphotypeCategoryModel.fromJson(Map<String, dynamic> json) {
    return MorphotypeCategoryModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        imageUrl: json["imageUrl"] ?? "");
  }
}
