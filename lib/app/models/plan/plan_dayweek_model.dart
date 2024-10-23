import 'package:inside_golf_mobile/app/constants/enum.dart';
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
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .where((plan) => plan.trainingType == PlanTrainingType.practice)
        .toList();
  }

  List<PlanDetailsModel> get parcoursList {
    return planDays
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .where((plan) => plan.trainingType == PlanTrainingType.parcours)
        .toList();
  }

  List<PlanDetailsModel> get physicList {
    return planDays
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .where((plan) => plan.trainingType == PlanTrainingType.physics)
        .toList();
  }

  List<PlanDetailsModel> get othersList {
    return planDays
        .expand<PlanDetailsModel>((p) => [...p.details!])
        .where((plan) => plan.trainingType == PlanTrainingType.other)
        .toList();
  }
}
