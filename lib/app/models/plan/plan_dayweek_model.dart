import 'package:inside_golf_mobile/app/models/plan/plan_day_model.dart';

class PlanDayWeekModel {
  final DateTime date;
  String? day;
  final List<PlanDayModel> planDays;

  PlanDayWeekModel({
    required this.date,
    required this.planDays,
    this.day,
  });
}
