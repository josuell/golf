import 'package:inside_golf_mobile/app/models/training/morphotype/morphotype_category_model.dart';

class MorphotypeTrajectoryModel {
  final MorphotypeCategoryModel trajectoryModel;

  MorphotypeTrajectoryModel({
    required this.trajectoryModel,
  });

  factory MorphotypeTrajectoryModel.fromJson(Map<String, dynamic> json) {
    return MorphotypeTrajectoryModel(
      trajectoryModel: MorphotypeCategoryModel.fromJson(json),
    );
  }
}
