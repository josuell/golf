import 'package:inside_golf_mobile/app/models/plan/percent/percent_data_plan_model.dart';

class PercentWeekPlanModel {
  final int? weekIndex;
  final PercentDataPlanModel? data;

  PercentWeekPlanModel({
    this.weekIndex,
    this.data,
  });

  factory PercentWeekPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentWeekPlanModel(
      weekIndex: json["week"] ?? 1,
      data: PercentDataPlanModel.fromJson(json["data"]),
    );
  }
}
