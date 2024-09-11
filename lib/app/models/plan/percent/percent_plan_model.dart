import 'package:inside_golf_mobile/app/models/plan/percent/percent_day_plan_modal.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_month_plan_modal.dart';
import 'package:inside_golf_mobile/app/models/plan/percent/percent_week_plan_modal.dart';

class PercentPlanModel {
  TotalPercentPlanModel? totalDay;
  TotalPercentPlanModel? totalWeek;
  TotalPercentPlanModel? totalMonth;
  List<PercentDayPlanModel>? daily = [];
  List<PercentWeekPlanModel>? weekly = [];
  List<PercentMonthPlanModel>? month = [];

  PercentPlanModel({
    this.totalDay,
    this.totalWeek,
    this.totalMonth,
    this.daily,
    this.weekly,
    this.month,
  });

  factory PercentPlanModel.fromJson(Map<String, dynamic> json) {
    return PercentPlanModel(
      totalDay: TotalPercentPlanModel.fromJson(json["totalDay"]),
      totalWeek: TotalPercentPlanModel.fromJson(json["totalWeek"]),
      totalMonth: TotalPercentPlanModel.fromJson(json["totalMonth"]),
      daily: (json["data"]["daily"] as List)
          .map((e) => PercentDayPlanModel.fromJson(e))
          .toList(),
      weekly: (json["data"]["weekly"] as List)
          .map((e) => PercentWeekPlanModel.fromJson(e))
          .toList(),
      month: (json["data"]["monthly"] as List)
          .map((e) => PercentMonthPlanModel.fromJson(e))
          .toList(),
    );
  }
}

class TotalPercentPlanModel {
  final int? totalDuration;
  final int? totalElapsed;
  final int? dailyAverage;
  final dynamic percent;

  TotalPercentPlanModel({
    this.totalDuration = 0,
    this.totalElapsed = 0,
    this.dailyAverage = 0,
    this.percent = 0,
  });

  factory TotalPercentPlanModel.fromJson(Map<String, dynamic> json) {
    return TotalPercentPlanModel(
      totalDuration: json["totalDuration"] ?? 0,
      totalElapsed: json["totalElapsed"] ?? 0,
      dailyAverage: int.tryParse((json["dailyAverage"]).toString()) ?? 0,
      percent: json["percent"] ?? 0,
    );
  }
}
