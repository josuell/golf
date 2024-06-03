import 'package:inside_golf_mobile/app/models/training/morphotype/morphotype_category_model.dart';

class MorphotypeModel {
  final MorphotypeCategoryModel categoryModel;
  final List<MorphotypeCategoryModel> morphotypeList;

  MorphotypeModel({
    required this.categoryModel,
    required this.morphotypeList,
  });

  factory MorphotypeModel.fromJson(Map<String, dynamic> json) {
    return MorphotypeModel(
      categoryModel: MorphotypeCategoryModel.fromJson(json),
      morphotypeList: List<MorphotypeCategoryModel>.from(
          MorphotypeCategoryModel.fromJson(json["morphotypes"]) as List),
    );
  }
}
