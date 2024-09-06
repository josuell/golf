import 'package:inside_golf_mobile/app/models/plan/add/sector_plan_model.dart';

class TrainingDataTypeModel {
  List<SectorPlanModel>? practice = [];
  List<SectorPlanModel>? parcours = [];
  List<SectorPlanModel>? physics = [];
  List<SectorPlanModel>? other = [];

  TrainingDataTypeModel({
    this.practice,
    this.parcours,
    this.physics,
    this.other,
  });

  factory TrainingDataTypeModel.fromJson(Map<String, dynamic> json) {
    return TrainingDataTypeModel(
      practice: (json['practice'] as List)
          .map((e) => SectorPlanModel.fromJson(e))
          .toList(),
      parcours: (json['parcours'] as List)
          .map((e) => SectorPlanModel.fromJson(e))
          .toList(),
      physics: (json['physique'] as List)
          .map((e) => SectorPlanModel.fromJson(e))
          .toList(),
      other: (json['other'] as List)
          .map((e) => SectorPlanModel.fromJson(e))
          .toList(),
    );
  }
}
