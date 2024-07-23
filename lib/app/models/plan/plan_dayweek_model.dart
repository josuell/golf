import 'package:inside_golf_mobile/app/models/plan/plan_day_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';

class PlanDayWeekModel {
  final DateTime date;
  String? day;
  final List<PlanDayModel> planDays;

  PlanDayWeekModel({
    required this.date,
    required this.planDays,
    this.day,
  });

  List<PlanDetailsModel> get allPlans {
    return planDays.expand<PlanDetailsModel>((p) => [...p.details!]).toList();
  }

  List<PlanDetailsModel> get practiceList {
    return planDays
        .where((plan) => plan.navigation == "Practice")
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .toList();
  }

  List<PlanDetailsModel> get parcoursList {
    return planDays
        .where((plan) => plan.navigation == "Parcours")
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .toList();
  }

  List<PlanDetailsModel> get physicList {
    return planDays
        .where((plan) => plan.navigation == "Physique")
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .toList();
  }

  List<PlanDetailsModel> get othersList {
    return planDays
        .where((plan) => plan.navigation == "Autres")
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .toList();
  }
}
