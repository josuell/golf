import 'package:inside_golf_mobile/app/models/plan/percent/percent_day_plan_modal.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_month_plan_modal.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_week_plan_modal.dart';

class PercentPlanModel {
  List<PercentDayPlanModel>? daily = [];
  List<PercentWeekPlanModel>? weekly = [];
  List<PercentMonthPlanModel>? month = [];

  PercentPlanModel({
    this.daily,
    this.weekly,
    this.month,
  });

  factory PercentPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentPlanModel(
      daily: (json["daily"] as List)
          .map((e) => PercentDayPlanModel.fromJson(e))
          .toList(),
      weekly: (json["weekly"] as List)
          .map((e) => PercentWeekPlanModel.fromJson(e))
          .toList(),
      month: (json["monthly"] as List)
          .map((e) => PercentMonthPlanModel.fromJson(e))
          .toList(),
    );
  }
}
