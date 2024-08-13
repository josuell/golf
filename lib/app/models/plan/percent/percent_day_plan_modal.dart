import 'package:inside_golf_mobile/app/models/plan/percent/percent_data_plan_model.dart';

class PercentDayPlanModel {
  final int? dayIndex;
  final PercentDataPlanModel? data;

  PercentDayPlanModel({
    this.dayIndex,
    this.data,
  });

  factory PercentDayPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentDayPlanModel(
      dayIndex: json["day"] ?? 1,
      data: PercentDataPlanModel.fromJson(json["data"]),
    );
  }
}
