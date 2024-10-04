import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';

class PlanDayModel {
  final String? trainingDate;
  final List<PlanDetailsModel>? details;

  PlanDayModel({
    this.trainingDate,
    this.details,
  });

  factory PlanDayModel.fromJson(Map<String, dynamic> json) {
    return PlanDayModel(
      trainingDate: json["trainingDate"],
      details: (json["details"] as List)
          .map((detail) => PlanDetailsModel.fromJson(detail))
          .toList(),
    );
  }
}
