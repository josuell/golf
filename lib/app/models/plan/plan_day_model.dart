import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';

class PlanDayModel {
  final String? trainingDate;
  final String? navigationUuid;
  final String? navigation;
  final int? navigationId;
  final List<PlanDetailsModel>? details;

  PlanDayModel({
    this.trainingDate,
    this.navigationUuid,
    this.navigation,
    this.navigationId,
    this.details,
  });

  factory PlanDayModel.fromJson(Map<String, dynamic> json) {
    return PlanDayModel(
      trainingDate: json["trainingDate"],
      navigationUuid: json["navigationUuid"],
      navigation: json["navigation"],
      navigationId: json["navigationId"],
      details: (json["details"] as List)
          .map((detail) => PlanDetailsModel.fromJson(detail))
          .toList(),
    );
  }
}
