import 'package:inside_golf_mobile/app/models/plan/percent/percent_data_plan_model.dart';

class PercentMonthPlanModel {
  final int? monthIndex;
  final PercentDataPlanModel? data;

  PercentMonthPlanModel({
    this.monthIndex,
    this.data,
  });

  factory PercentMonthPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentMonthPlanModel(
      monthIndex: json["month"] ?? 1,
      data: PercentDataPlanModel.fromJson(json["data"]),
    );
  }
}
